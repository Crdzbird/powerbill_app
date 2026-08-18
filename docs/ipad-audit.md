# iPad audit

What each screen does with a tablet canvas today, and what it should do. This
is the input to B2, B3 and B4. Findings are from an iPad (A16), 820x1180
points, portrait, on a wiped install. What was not put on a device is marked as
such rather than guessed at.

## The infrastructure is already there

Nothing below needs new plumbing.

- `PowerbillBreakpoint.resolve` classes by **width**, so a portrait iPad (820)
  and a landscape phone (844) are both `tablet`, and an iPad Pro 13 in
  landscape (1366) is `desktop`.
- `PowerbillLayout.of` already carries per-class `margin`, `gutter`,
  `sectionGap`, `cardPadding` and a `contentMaxWidth` of 720 for tablet and up.
- The navigation rail already replaces the bottom bar at 600, and works.

The gap is that almost nothing reads the tokens. `contentMaxWidth` has exactly
one consumer, `AdaptiveScrollView`, so a screen that does not use it neither
caps its width nor gains anything from the extra room.

| Screen | Uses `AdaptiveScrollView` | Capped at 720 |
| --- | --- | --- |
| Dashboard | no | no |
| Best hours | yes | partly, see below |
| Compare | yes | yes |
| Charge | yes | yes |
| History | yes | yes |
| Day trend | no | no |
| Settings | no | no |
| Discover | yes | yes |

## Per screen

### Dashboard, the worst first impression

The phone column centred in the canvas with the price, the animation and the
cheapest row spaced apart by voids. Roughly 60 percent of the screen carries
nothing on a 10.9 inch iPad, and it gets worse on a 13. Nothing is broken and
nothing overflows. It simply shows the same amount as a phone, larger.

Wants: the price and its band in one column, the day's chart and the cheapest
window beside it, so the tablet answers "what does today look like" without a
second tap.

### Settings, the weakest screen in the app

Full bleed, edge to edge, no cap. A row's label sits at the far left and its
switch at the far right, roughly 700 points apart, which is a long way to
travel to confirm you toggled the thing you meant to. Being a pushed route it
also loses the navigation rail, so the app's chrome disappears entirely.

Wants: the width cap at minimum, which is a one line change and fixes the
label-to-switch distance on its own. Two columns of grouped sections would use
the canvas properly.

### Day trend

Chart is uncapped and takes half the viewport, the draggable sheet peeks at the
bottom, and between the x-axis and the sheet sits roughly 280 points of
nothing. The list rows have the same label-left value-right stretch as
Settings.

Wants: at tablet width the list belongs beside the chart rather than under a
sheet. A draggable sheet is a phone idiom for a screen with no room; this
screen has room.

### Best hours

Capped, but the appliance chip row runs past the right edge and is cut mid
word. It scrolls, so nothing is unreachable, but it reads as broken rather than
as scrollable.

Wants: the picker beside the window card, and a chip row that either wraps or
ends with a fade so it looks deliberate.

### Compare

The best behaved of the lot: capped, readable, nothing clipped. Three source
cards stacked vertically with about 40 percent of the height empty below them.

Wants: the cards side by side. This is the one screen whose content is
literally a comparison, so a row is the honest shape for it.

Not a layout finding, but visible here: the Ceuta y Melilla card shows "0
intervals" and "Nothing published for this day". A reviewer sees an empty card
in the middle of the comparison. Worth deciding whether an unpublished series
belongs on this screen at all.

### History

Capped and correct. The month grid stays square, the summary reads well, the
legend sits where it should. It is the reference for what the others should
look like.

Wants: little. At desktop width the summary could sit beside the grid rather
than above it, but nothing here is wrong.

### Charge and Discover

Both capped and both fine. Charge would read better with its form beside its
result, in the same way as Best hours. Discover is a list of cards and a cap is
all it needs.

## Not covered yet

- **Landscape.** Not put on a device. By width, landscape iPad stays `tablet`
  and iPad Pro 13 landscape crosses into `desktop`, so the classes are already
  right; what is unverified is whether the vertical fractions in Day trend and
  the dashboard still hold when the height halves.
- **iPad Pro 13 (1024x1366).** Every complaint above about empty space gets
  worse in proportion. Worth a pass once B2 to B4 land rather than before.
- **Split view and Slide Over.** A universal app gets these for free and they
  produce widths no phone ever has. `resolve` handles them by width, so they
  should fall out, but they have not been looked at.
