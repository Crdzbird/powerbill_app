import 'dart:async';

import 'package:app/presentation/legal/policy_unavailable.dart';
import 'package:app/presentation/legal/privacy_policy_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// A legal document, fetched rather than bundled.
///
/// Served by the API so a correction does not need a store release. The cost
/// is that it can fail to load, which is why the error state is a real state
/// with a retry rather than an empty screen — this is the page someone opens
/// specifically to find out what happens to their data, and silence is the
/// wrong answer to that question.
class PrivacyPolicyScreen extends StatelessWidget {
  /// The privacy policy.
  const PrivacyPolicyScreen({super.key}) : _terms = false;

  /// The terms of service. Same shape, same reader, different document.
  const PrivacyPolicyScreen.terms({super.key}) : _terms = true;

  final bool _terms;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final client = PowerbillApiClient();
        final cubit = PrivacyPolicyCubit(
          _terms ? client.fetchTermsOfService : client.fetchPrivacyPolicy,
        );
        unawaited(cubit.load(context.l10n.localeName));
        return cubit;
      },
      child: _PrivacyPolicyView(isTerms: _terms),
    );
  }
}

class _PrivacyPolicyView extends StatelessWidget {
  const _PrivacyPolicyView({required this.isTerms});

  final bool isTerms;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // A long document, so there is always something to pass under the
      // pane. AdaptiveScrollView turns the inset into scroll padding.
      extendBodyBehindAppBar: GlassScope.isActiveIn(context),
      appBar: GlassAppBar(
        centerTitle: true,
        title: Text(
          isTerms ? context.l10n.termsOfService : context.l10n.privacyPolicy,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
        builder: (bContext, state) => switch (state) {
          PrivacyPolicyLoading() => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          PrivacyPolicyFailure() => PolicyUnavailable(
            onRetry: () => unawaited(
              bContext.read<PrivacyPolicyCubit>().load(
                context.l10n.localeName,
              ),
            ),
          ),
          PrivacyPolicyLoaded(:final document) => CustomScrollView(
            slivers: [LegalDocumentSlivers(document: document)],
          ),
        },
      ),
    );
  }
}
