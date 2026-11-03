import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The appliance picker, before it has anything to pick from.
///
/// The same 48 point box and the same 16 point inset as `ApplianceSelector`,
/// and chips at the width the shipped five actually come out at, so the card
/// below does not jump when the real row arrives.
final class ApplianceChipsSkeleton extends StatelessWidget {
  const ApplianceChipsSkeleton({super.key});

  /// What the app ships with, which is what is there before anybody adds one.
  static const List<double> _widths = [172, 148, 138, 140, 128];

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _widths.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, index) => Center(
        child: SkeletonBlock(
          width: _widths[index],
          height: 32,
          radius: PowerbillRadius.full,
        ),
      ),
    ),
  );
}
