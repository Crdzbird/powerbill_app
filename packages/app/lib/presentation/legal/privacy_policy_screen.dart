import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/legal/policy_unavailable.dart';
import 'package:app/presentation/legal/privacy_policy_cubit.dart';
import 'package:app/presentation/widgets/glass_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The privacy policy, fetched rather than bundled.
///
/// Served by the API so a correction does not need a store release. The cost
/// is that it can fail to load, which is why the error state is a real state
/// with a retry rather than an empty screen — this is the page someone opens
/// specifically to find out what happens to their data, and silence is the
/// wrong answer to that question.
class PrivacyPolicyScreen extends StatelessWidget {
  /// Creates the screen.
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = PrivacyPolicyCubit(
          PowerbillApiClient().fetchPrivacyPolicy,
        );
        unawaited(cubit.load(context.l10n.localeName));
        return cubit;
      },
      child: const _PrivacyPolicyView(),
    );
  }
}

class _PrivacyPolicyView extends StatelessWidget {
  const _PrivacyPolicyView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlassAppBar(
        centerTitle: true,
        title: Text(
          context.l10n.privacyPolicy,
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
