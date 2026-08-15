import 'package:app/presentation/powerbill_tabholder/view/powerbill_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class PowerbillScreen extends StatelessWidget {
  const PowerbillScreen({
    required this._navigationShell,
    super.key,
  });
  final StatefulNavigationShell _navigationShell;

  @override
  Widget build(BuildContext context) {
    return PowerbillView(navigationShell: _navigationShell);
  }
}
