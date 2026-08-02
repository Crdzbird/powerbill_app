import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'onesignal_state.dart';

/// Owns push notification permission and topic subscriptions.
///
/// ## Subscriptions live on the backend now
///
/// The app used to add and remove OneSignal tags itself. The backend now owns
/// them behind `/api/subscriptions`, so this cubit sends the desired state and
/// treats the API's answer as the truth.
///
/// ## `topics` is the complete desired state, not a delta
///
/// Every write sends the full set. Anything omitted is unsubscribed, which is
/// what makes the call idempotent: a retry re-asserts the same state instead
/// of toggling it, so a flaky network cannot silently flip a switch.
final class OnesignalCubit extends Cubit<OnesignalState> {
  OnesignalCubit(
    OneSignalNotifyDatasource oneSignalNotifyDatasource,
    DevicePermissionDatasource devicePermissionDatasource,
    PowerbillRepository powerbillRepository,
  ) : _devicePermissionDatasource = devicePermissionDatasource,
      _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
      _powerbillRepository = powerbillRepository,
      super(
        OnesignalState(
          hasPermission: oneSignalNotifyDatasource.hasPermission,
        ),
      );

  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final DevicePermissionDatasource _devicePermissionDatasource;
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
  Future<void> setTopic(SubscriptionTopic topic, {required bool enabled}) {
    final desired = {...state.topics};
    if (enabled) {
      desired.add(topic);
    } else {
      desired.remove(topic);
    }
    return _apply(desired);
  }

  /// Subscribes to every topic, or unsubscribes from all of them.
  Future<void> setAll({required bool enabled}) =>
      _apply(enabled ? SubscriptionTopic.values.toSet() : const {});

  /// Pushes [desired] to the backend as the complete state.
  Future<void> _apply(Set<SubscriptionTopic> desired) async {
    emit(state.copyWith(isBusy: true, clearError: true));

    // Asking for any topic implies asking for permission first — a
    // subscription the OS will never deliver is not worth recording.
    if (desired.isNotEmpty && !await _ensurePermission()) {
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

  Future<bool> _ensurePermission() async {
    try {
      final granted = await _devicePermissionDatasource.checkPermission(
        Permission.notification,
      );
      if (granted) return true;
      final status = await _devicePermissionDatasource.requestPermission(
        Permission.notification,
      );
      if (!status.hasGranted) return false;
      await _oneSignalNotifyDatasource.enableRequestPermission();
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  /// Whether the OS currently grants notification permission.
  Future<bool> hasPermission() => _ensurePermission();
}
