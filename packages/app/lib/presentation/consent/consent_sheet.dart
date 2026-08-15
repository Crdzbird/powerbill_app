import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The shape both first-run questions share: prose, then two equal answers.
///
/// ## Why the prose scrolls and the buttons do not
///
/// Written as one `Column` that sized itself to its words, both sheets
/// overflowed on a short screen: 74 pixels on a 360 by 640 phone, which put
/// the buttons under the gesture bar and left the question unanswerable. The
/// app was stuck on its own first screen, and only on the small devices least
/// likely to be the one it was built on.
///
/// So the words scroll and the answers do not. The alternative, scrolling the
/// whole sheet, hides the buttons below the fold on exactly the screens that
/// already have the least room, and a consent prompt whose answers have to be
/// hunted for is not consent. This way the question is always answerable and
/// it is the explanation that gives ground, which is the right way round: the
/// explanation can be read at leisure, the decision cannot be made at all
/// without a button.
///
/// `Flexible` rather than `Expanded`, so a screen with room to spare still
/// gets a sheet only as tall as it needs to be.
class ConsentSheet extends StatelessWidget {
  /// Creates the sheet body.
  const ConsentSheet({
    required this.title,
    required this.prose,
    required this.decline,
    required this.accept,
    super.key,
  });

  /// The question, as a heading.
  final String title;

  /// What is being asked, in full. Scrolls when the screen is too short.
  final List<Widget> prose;

  /// The answer that changes nothing. Placed first, and styled no more
  /// quietly than [accept]: a prompt with a hard-to-find "no" is not consent.
  final Widget decline;

  /// The answer that opts in.
  final Widget accept;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space6,
        PowerbillSpacing.space5,
        PowerbillSpacing.space6,
        PowerbillSpacing.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: PowerbillSpacing.space4),
                  ...prose,
                ],
              ),
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space5),
          Row(
            spacing: PowerbillSpacing.space3,
            children: [
              Expanded(child: decline),
              Expanded(child: accept),
            ],
          ),
        ],
      ),
    );
  }
}
