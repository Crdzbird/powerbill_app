# UI redesign

## The reading

PowerBill is an **Operate** surface. People open it to finish a thought, not to
be sold to and not to browse. So precision and restraint outrank expression,
platform conventions outrank house style, and motion has to earn its place
rather than fill a quota. Brand lives in type, palette, density and one
signature element.

Work type is **redesign**: the content and the functions stay, the look is
replaced. The old look is evidence, not authority.

Pinned, and honoured throughout: the steel blue the controls already use, the
Kansas typeface and the other seven the user can pick, the token set in
`powerbill_ui`, the colour-vision work (a price band is never carried by colour
alone), seventeen languages including Arabic right to left, and Liquid Glass as
a chrome material that starts on for iOS and can be turned off in Settings.

## The finding

The app's best asset is the stepped, band-coloured day curve on Day trend. It
is genuinely distinctive: hourly steps rather than a smoothed spline, which is
honest about how a tariff actually changes, coloured by band, with the peak and
the trough marked. Nothing else in this category looks like it.

It is two taps from the first screen, behind a cartoon lightbulb.

The dashboard instead gives its focal centre to that lightbulb and its headline
to `0.03395 EUR/kWh (incl. tax)`: five decimals nobody reads, with a unit
string longer than the number, repeated three times on one screen. The useful
judgement, "Low", is set at a third the size of the figure it qualifies.

That is the same complaint Apple made. A reviewer who opens this app sees one
number and an illustration, and concludes there is not much here. There is a
lot here. The first screen does not show it.

## Scoring the dashboard against the seven app questions

| Question | Verdict |
| --- | --- |
| 1. Is the screen's one question the biggest thing? | Fail. The biggest thing is a 5-decimal figure; the answer is small. |
| 2. Is the most frequent job one tap away? | Partial. "When do I run the washing machine" is a tab away; the day's shape is behind a lightbulb. |
| 3. Do figures name their baseline? | Fail. "Low" is relative to today's spread and nothing says so. |
| 4. Does colour carry meaning and only meaning? | Partial. Bands are correct and have a non-colour cue. The lightbulb's yellow and the chart's vertical gradient are decoration. |
| 5. Is everything the product promises visible up front? | Fail. History, alerts, tomorrow and the day curve are all invisible from here. |
| 6. All states designed, worst case survived? | Unknown. Negative prices occur in this market and are untested at headline size. |
| 7. Does one element make it this product's own? | Fail. The signature element is generic clip art. The distinctive thing is hidden. |

## The structural move

**The dashboard absorbs the day curve, and Day trend stops being a route.**

One change answers most of the above. The first screen becomes: the band
judgement, the price, today's curve with "now" marked on it, and the cheapest
window. The lightbulb goes. A route disappears rather than being added, and the
app's best work becomes its face.

## Priorities

### P0, the first screen (done)

1. **Put the day curve on the dashboard** and delete the lightbulb. The curve
   is the content; the illustration was occupying the place content belongs.
   Both phone layouts carry it now, and `lottie` has left the app with it.
2. **Invert the hierarchy.** The band word is the headline at display size and
   the price is secondary. Full precision belongs in the hourly list, not in
   60pt type.
3. **Round the headline price to three decimals.** Five is false precision at
   that size. Tabular figures, and the decimal separator comes from the locale
   so Spain reads `0,359` rather than `0.359`.
4. **State the unit once.** One caption under the price block. The cheapest
   card and the pre-tax line carry bare figures.
5. **Mark "now" on the curve.** A dashed rule through the middle of the
   current interval, labelled, and a neutral dot where it meets the step. The
   interval rather than the minute: the curve is stepped because a tariff is,
   and a line creeping across a flat step would imply a precision the data
   does not have.
6. **Give the band bar a scale.** Today's cheapest and dearest at the ends,
   both with tax on them so they agree with the headline, and the end of the
   fill as the marker.
7. **Drop the ticking seconds** from the navigation bar. The tick itself
   stayed, as `TariffTicker`, because it is what re-resolves which interval is
   current; it ticks every ten seconds now rather than every one.

Found while looking at the result: **the price bar had never drawn its fill**.
The filled box is a non-positioned child of a loose `Stack`, so without a
`heightFactor` it was offered zero to four points and took zero. Every row of
the day list and the dashboard's own bar drew an empty grey track. The only
test on it measured width, which is how it survived. Fixed, with a test that
measures height.

### P1, the rest of the phone (done)

8.  The hourly list is a sheet from the dashboard's curve rather than a screen
    behind it. Tapping the curve used to replace the branch with a screen
    whose first half was the same curve again; the day trend route keeps the
    job it is needed for, a day chosen out of the History calendar. The unit
    is in the column header, twice, once over each column, instead of
    forty-eight times in the rows.

    The same pass found both figures in a row formatted differently: the taxed
    one was built from `asPrice`, which always writes a point, while the
    pre-tax one under it used the publisher's label, which in Spanish writes a
    comma. Every row carried one of each. Both come from the same formatter
    now.

9.  The appliance chip row fades at the trailing edge. It already had a
    `FadingEdgeScrollView` and the fade had never once been drawn: the state
    starts at "not scrollable", every path that recomputed it needs a scroll
    position with dimensions, and the first frame has none, so it gave up and
    nothing asked again until the reader scrolled, which is the one moment the
    fade was there to invite. The fraction was also too small to see, and is
    now about fifty points, roughly the sliced part of a chip.

10. Compare, Best hours, History and Plan a charge hold their own shape while
    they load, each built from `SkeletonBlock`, instead of showing a centred
    spinner and then jumping to a completely different layout. The empty and
    error states those screens already had are unchanged and good.

11. The curve's ramp is aligned to the band boundaries. It used to spread
    green to red evenly over the chart's y extent at fixed stops, which are
    positions in a box and not prices, so on a day with one expensive evening
    the line went amber through hours the rest of the app calls cheap. The
    boundaries now come from the two constants `PriceBand` itself bands with,
    and the stops are doubled so each band has an edge rather than a blend.
    The area under the curve is one neutral wash: it carried the same ramp,
    which let a red line sit over green fill, and it was opaque enough to bury
    the gridlines it sits on.

Found while looking at the result: **the dashboard's cheapest hour was not
today's**. It came from a query for "the cheapest of the most recent cached
day", so from the evening on, once tomorrow's prices were cached, the card
read tomorrow's cheapest hour under today's curve at a price outside the scale
directly above it. It is taken from the rows on screen now. Two tax-basis
captions on Best hours were also breaking mid-phrase, leaving a line ending
`(excl.` and the next beginning `tax)`; the screen states its basis once, in
its introduction.

### P2, the tablet (done)

`docs/ipad-audit.md` was the input, and it had gone stale: Settings, the
screen it called the weakest in the app, is already two capped columns, and
the day trend screen already puts the list beside the chart. What was left
was put on an iPad (A16) in both orientations and worked from what was on the
screen rather than from the document.

12. The cap now exists as a widget, `ReadableWidth`, so a screen that is not
    a scroll view can use the token. `contentMaxWidth` had one consumer for
    as long as it has existed, which is why the screens that needed it most
    went without.

    It also gained a second measure. `readableWidth` is 720 and is about line
    length; the audit's complaint is about a label at one edge and a figure at
    the other, which is a different thing and gives up sooner. The dashboard's
    price block caps at the new `rowWidth` of 480, where its band scale had
    been a hairline six hundred points long and its cheapest-hour card had the
    same stretch the audit opened with about Settings. The curve underneath
    keeps the full width, because it is read left to right and spends every
    point on another readable hour.

13. The two-column shapes the audit named are in place, and two of them were
    already. What changed:

    - A portrait tablet gave the curve 46 percent of its height and then
      centred the result, so two hundred points arrived as nothing under the
      navigation bar. It is 56 now and the screen fills.
    - A landscape tablet split three to two, which was right while the price
      column grew to whatever it was given. Capped, it left seventy points of
      nothing on either side of the price and squeezed the curve into a box
      taller than it is wide. The price takes 480 and the curve takes the
      rest.
    - The appliance picker on Best hours sat inside the left column, so a
      tablet showed two and a half chips where a phone shows three. It is
      above the split now and a portrait iPad shows five.

    Compare's source cards are deliberately not in a row. The audit asked for
    it, and the two-column split that landed since measures better: each card
    carries three prices across, and on a 10.9 inch iPad a third of the
    content width is about 220 points, which fits one of them.

### P3, craft (done)

14. Broken on purpose, and it broke. The suites are
    `break_dashboard_test.dart`, `break_day_test.dart` and
    `break_chrome_test.dart`: a price below zero at headline size, every band
    word in all twenty-nine locale files, Arabic, days that are entirely
    negative or entirely flat or empty, and text up to five times the default.

    Four things gave way, none of which any screenshot had caught:

    - **The hourly list threw** rather than rendered at the accessibility
      sizes. Its row was a `PlatformTile`, which lays its trailing widget out
      at whatever width that widget asks for and asserts when the answer is
      wider than the tile, and two five-decimal figures at four times the size
      are wider than a phone. It is a bounded Row now; nothing in it was ever
      tappable.
    - **The tab bar overflowed by twenty-two points** and clipped all three
      labels. Both platforms' bars take a fixed height that does not grow with
      the label under the glyph. It grows now, to twice the default and no
      further, and the labels are clamped to the same factor so they cannot
      ask for a box the bar will not give them: past that they broke mid-word,
      which is how three tabs came to read "PowerBil l", "Best hours" and
      "Compar e".
    - **The band scale overflowed** at three times the size. Two
      six-character prices and a bar no longer fit a phone. The ends are
      labels on a graphic rather than prose, so they shrink with it, which is
      the trade the band word above them already makes.
    - **The list header overflowed** at four times. It is a `Wrap` now, so
      the unit captions take a line of their own rather than being scaled
      down: those are text to be read.

    The chart's axis labels stop growing partway up, for the same reason as
    the scale's ends and because the axis reserves a fixed strip for them.

15. The motion was audited rather than assumed. `PowerbillMotion` had been
    carrying a documented reduced-motion contract and **no users at all**
    since it was written. Three things move in this app and none of them
    checked:

    - The skeletons, which four screens now hold full-page, so the sweep
      across them is the largest movement there is. It is a dim instead under
      Reduce Motion, rather than simply stopping, because some of those
      placeholders are real text at a placeholder value and a still,
      full-strength `0.00000` reads as a price.
    - `MarqueeText`, which scrolls any label that overflows. It holds still
      now and the fading edge says there is more, which is the whole of what
      the movement was telling anyone.
    - The toast, which slides up from the bottom. Opacity alone now, over the
      tokens' capped duration, which is the first thing to use them.

    No entrances on load were found to remove. The splash fades in, which is
    the one screen that is allowed to.

### P4, atmosphere (done)

After P3 the screens were correct and still read as plain. Of three directions
offered (draw more of the data, add atmosphere, or an instrument with a dial),
atmosphere was chosen. It deliberately overrides two rules this document set
before it, and the guardrails below are rewritten to say where the new line
is.

15. **The band washes the dashboard.** The current band's colour fades down
    from behind the frosted bar, lifted to a light shade of its hue so the
    peak's maroon reads as warning rather than grey. It is gone before the
    chart starts, it crossfades only when the band changes, and the word and
    glyph still carry the verdict on their own.

16. **The curve is filled by band.** Each interval is filled in its own
    band's colour, so the fill and the stroke agree by construction. The
    current hour is filled more strongly and the now dot carries a halo. The
    stroke's ramp is now laid over the whole chart: fl_chart's default box is
    the spots' extent, sixteen percent shorter than the range the ramp's stops
    were computed against, so every band boundary on the line had been drawn
    slightly above its price.

17. **The price counts up** when it arrives and when the hour turns, and on
    nothing else. Every frame is formatted by the same rounding the settled
    figure uses, and under Reduce Motion it does not count.

18. **The hero scale is a real scale.** A track, a fill that strengthens
    towards now and a glowing knob, across the row. It had been a third of
    the row wide: its ends were loose flexes given an equal share.

19. **Two tiles under the curve.** The cheapest hour, and tomorrow: its
    average against today's once the day-ahead prices are cached, and when
    they will be before that. Tomorrow was already being cached for the home
    screen widget and never reached the screen.

20. **Best hours draws its slot.** The day's curve with the recommended slot
    lit in its own colours and the rest thinned, on a card washed in the
    slot's band. Banded against the whole day, as the dashboard is: banded
    against what was left of it, 22:00 came out cheap at six in the evening.
    Cost and saving are figures in cents rather than five-decimal sentences.

21. **Compare draws one axis.** Each source is a span from its cheapest to its
    dearest with the average marked, all against the same axis, so the
    wholesale market's reach is visible before a figure is read. Three
    decimals, the unit once per card, the tax note once per screen.

22. **Loading reads as loading.** The shimmer was the brand blue and filled
    every card solid. It is the neutral surface ramp now, and placeholder
    cards are outlined so the shape inside them shows.

## What not to do

The temptation with a "thin" rejection is to add surface. P4 added some, so
the line it drew is worth stating.

Colour behind content only where it is the verdict itself, only at a strength
that leaves type legible, and never as the only channel. No glass over
anything being read: the dashboard's tiles and the Compare cards are raised
surfaces, not glass, because the shader budget is spent on the bars. No icon
chips in tinted squares, no second accent colour, and no colour on a chart
that does not mean a band. A price moves only to show a real change of value.

## The signature element

It is the stepped band-coloured day curve. Once it is on the first screen it
should also become the app's face everywhere else: the widget, the store
screenshots, and eventually the icon. An app whose identity is its own data,
drawn well, cannot be mistaken for a template.

## Checks run, and not

The skill's browser-based gate does not apply to Flutter. The equivalents are
golden tests and simulator screenshots.

Run against P0 to P3: every package's tests, including the dashboard layout
at 1x to 4x text in both orientations, the tablet cap, the four skeletons at
4x, the list's unit and separators in English and Spanish, the chip row's
fade at rest, the reduced-motion forms, and the break suites above; an
iPhone 18 Pro in light and dark, portrait and landscape, at the largest
accessibility text size, and in Arabic; an iPad (A16) in both orientations
across the dashboard, the hourly sheet, Best hours, Compare, History, Day
trend and Settings.

Not run: goldens, iPad Pro 13, split view and Slide Over, Reduce Motion on a
device rather than in a test, and the eleven languages other than English,
Spanish and Arabic, which are covered by the locale sweep in
`break_dashboard_test.dart` but not by a screenshot.
