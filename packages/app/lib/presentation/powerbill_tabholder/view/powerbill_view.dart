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
    return Scaffold(
      body: PowerbillBody(
        index: _navigationShell.currentIndex,
        onTap: _navigationShell.goBranch,
        child: _navigationShell,
      ),
      bottomNavigationBar: PowerbillNavBar(
        index: _navigationShell.currentIndex,
        onTap: _navigationShell.goBranch,
      ),
    );
  }
}
