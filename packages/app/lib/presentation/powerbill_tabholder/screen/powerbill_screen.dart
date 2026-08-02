import 'package:app/presentation/powerbill_tabholder/view/powerbill_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PowerbillScreen extends StatelessWidget {
  const PowerbillScreen({
    required StatefulNavigationShell navigationShell,
    super.key,
  }) : _navigationShell = navigationShell;
  final StatefulNavigationShell _navigationShell;

  @override
  Widget build(BuildContext context) {
    return PowerbillView(navigationShell: _navigationShell);
  }
}
