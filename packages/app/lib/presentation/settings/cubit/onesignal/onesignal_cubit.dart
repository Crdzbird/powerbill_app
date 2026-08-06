import 'dart:async';
import 'package:app/presentation/settings/cubit/onesignal/notification_permission.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

part 'onesignal_state.dart';

/// Owns topic subscriptions; permission is [NotificationPermission]'s.
///
/// The app used to add and remove OneSignal tags itself. The backend owns them
/// behind `/api/subscriptions` now, so this sends the desired state and treats
/// the API's answer as the truth — including which topics exist at all.
///
/// Every write sends the **full** set: anything omitted is unsubscribed, which
/// is what makes the call idempotent, so a retry re-asserts the same state
/// rather than toggling it and a flaky network cannot flip a switch.
final class OnesignalCubit extends Cubit<OnesignalState> {
  OnesignalCubit(
    OneSignalNotifyDatasource oneSignalNotifyDatasource,
    DevicePermissionDatasource devicePermissionDatasource,
    PowerbillRepository powerbillRepository,
  ) : _permission = NotificationPermission(
        devicePermissionDatasource,
        oneSignalNotifyDatasource,
      ),
      _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
      _powerbillRepository = powerbillRepository,
      super(
        OnesignalState(
          hasPermission: oneSignalNotifyDatasource.hasPermission,
        ),
      );

  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final NotificationPermission _permission;
  final PowerbillRepository _powerbillRepository;

  void init(String appId, {bool isDebug = false}) {
    try {
      _oneSignalNotifyDatasource
        ..init(appId)
        ..logLevel(OSLogLevel.verbose, isDebug: isDebug);
      // Fire-and-forget: init() is called synchronously from bootstrap, and a
      // failure to opt out of location sharing must not block startup.
      unawaited(_oneSignalNotifyDatasource.disableLocationDataShare());
      emit(
        state.copyWith(
          hasPermission: _oneSignalNotifyDatasource.hasPermission,
        ),
      );
    } on Exception catch (_) {
      emit(state.copyWith(hasPermission: false));
    }
  }

  /// Loads the catalogue of topics the backend offers.
  ///
  /// Separate from [load]: the catalogue is public and says what *can* be
  /// subscribed to, while the subscription needs a device token and says what
  /// is. The screen is useful with the first even without the second.
  Future<void> loadCatalogue() async {
    final (error, topics) = await _powerbillRepository.topics();
    if (error != null) {
      emit(state.copyWith(error: error));
      return;
    }
    emit(state.copyWith(catalogue: topics ?? const [], clearError: true));
  }

  /// Loads the subscription the backend currently holds for this device.
  ///
  /// A `404` means the backend has never seen this token, which is simply "no
  /// subscriptions" — not an error worth showing.
  Future<void> load() async {
    final token = await _oneSignalNotifyDatasource.deviceToken();
    if (token == null || token.isEmpty) return;

    final result = await _powerbillRepository.getSubscription(token);
    final error = result.$1;
    if (error != null) {
      if (error.code == ApiErrorCode.notFound) {
        emit(state.copyWith(topics: const {}, clearError: true));
        return;
      }
      emit(state.copyWith(error: error));
      return;
    }
    emit(
      state.copyWith(
        topics: result.$2?.topics ?? const {},
        clearError: true,
      ),
    );
  }

  /// Turns one topic on or off, leaving the other alone.
  ///
  /// Both switches funnel through here, and each call sends both current
  /// values as one `POST`.
  Future<void> setTopic(String topic, {required bool enabled}) {
    final desired = {...state.topics};
    if (enabled) {
      desired.add(topic);
    } else {
      desired.remove(topic);
    }
    return _apply(desired);
  }

  /// Subscribes to every topic in the loaded catalogue, or to none — so this
  /// can only ever ask for topics the server accepts.
  Future<void> setAll({required bool enabled}) => _apply(
    enabled ? {for (final topic in state.catalogue) topic.name} : const {},
  );

  /// Pushes [desired] to the backend as the complete state.
  Future<void> _apply(Set<String> desired) async {
    emit(state.copyWith(isBusy: true, clearError: true));

    // Asking for any topic implies asking for permission first — a
    // subscription the OS will never deliver is not worth recording.
    if (desired.isNotEmpty && !await _permission.ensure()) {
      emit(state.copyWith(isBusy: false, hasPermission: false));
      return;
    }

    final token = await _oneSignalNotifyDatasource.deviceToken();
    if (token == null || token.isEmpty) {
      emit(
        state.copyWith(
          isBusy: false,
          error: const ApiError.malformed(
            'OneSignal has not registered this device yet.',
          ),
        ),
      );
      return;
    }

    // Unsubscribing from everything is a DELETE; the API answers 204.
    final result = desired.isEmpty
        ? await _powerbillRepository.clearSubscription(token)
        : await _powerbillRepository.setSubscription(
            deviceToken: token,
            topics: desired,
          );

    final error = result.$1;
    if (error != null) {
      // The switch stays where the server says it is, not where the tap put
      // it, so a failed write never leaves the UI lying about the state.
      emit(state.copyWith(isBusy: false, error: error));
      return;
    }

    emit(
      state.copyWith(
        isBusy: false,
        topics: desired,
        // Reaching here with a non-empty set means _ensurePermission passed.
        hasPermission: desired.isNotEmpty || state.hasPermission,
        clearError: true,
      ),
    );
  }

  /// Whether the OS currently grants notification permission.
  Future<bool> hasPermission() => _permission.ensure();
}
