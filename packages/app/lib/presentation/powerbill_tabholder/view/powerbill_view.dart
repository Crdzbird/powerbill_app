import 'package:app/presentation/consent/analytics_consent_gate.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_body.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PowerbillView extends StatelessWidget {
  const PowerbillView({
    required StatefulNavigationShell navigationShell,
    super.key,
  }) : _navigationShell = navigationShell;
  final StatefulNavigationShell _navigationShell;

  @override
  Widget build(BuildContext context) {
    // Above the tabs and below the providers: the first place with a
    // Navigator under it that is not a screen tested in isolation.
    return AnalyticsConsentGate(
      child: Scaffold(
        body: PowerbillBody(
          index: _navigationShell.currentIndex,
          onTap: _navigationShell.goBranch,
          child: _navigationShell,
        ),
        bottomNavigationBar: PowerbillNavBar(
          index: _navigationShell.currentIndex,
          onTap: _navigationShell.goBranch,
        ),
      ),
    );
  }
}
