import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// What the privacy screen can be showing.
sealed class PrivacyPolicyState {
  const PrivacyPolicyState();
}

/// Fetching.
final class PrivacyPolicyLoading extends PrivacyPolicyState {
  /// Creates the loading state.
  const PrivacyPolicyLoading();
}

/// Fetched and parsed.
final class PrivacyPolicyLoaded extends PrivacyPolicyState {
  /// Creates the loaded state.
  const PrivacyPolicyLoaded(this.document);

  /// The policy to render.
  final LegalDocument document;
}

/// Could not be fetched, or came back with nothing in it.
final class PrivacyPolicyFailure extends PrivacyPolicyState {
  /// Creates the failure state.
  const PrivacyPolicyFailure();
}

/// Fetches the policy for a language.
///
/// A function rather than the datasource: the client is a sealed class, so it
/// cannot be faked from outside its library, and this cubit makes exactly one
/// call. Depending on the call rather than the whole surface is both testable
/// and a truer statement of what it needs.
typedef PrivacyPolicyFetch =
    Future<(ApiError?, ApiEnvelope<Map<String, dynamic>>?)> Function({
      String? language,
    });

/// Loads the privacy policy for a locale.
final class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState>
    with ClosedGuard<PrivacyPolicyState> {
  /// Creates the cubit over [_fetch].
  PrivacyPolicyCubit(this._fetch) : super(const PrivacyPolicyLoading());

  final PrivacyPolicyFetch _fetch;

  /// Fetches the policy in [language], falling back server-side.
  ///
  /// An empty document counts as a failure. A policy that parsed but has no
  /// sections renders as a blank page, which looks like the app hiding
  /// something rather than like the network being down.
  Future<void> load(String language) async {
    emit(const PrivacyPolicyLoading());
    final (error, envelope) = await _fetch(language: language);
    if (error != null || envelope == null) {
      emit(const PrivacyPolicyFailure());
      return;
    }
    final document = LegalDocument.fromJson(envelope.data);
    emit(
      document.isEmpty
          ? const PrivacyPolicyFailure()
          : PrivacyPolicyLoaded(document),
    );
  }
}
