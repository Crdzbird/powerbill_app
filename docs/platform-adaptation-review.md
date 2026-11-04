# Platform adaptation, widget by widget

A sweep of every widget in the workspace against what iOS expects, what the
shared `powerbill_ui` widgets already provide, and what Flutter 3.47 changed.
Findings carry `file:line`, and "What was applied" at the end says what came
of each. The order they are written in is the order they were found, including
the first one, which a simulator then demolished.

## What the documentation actually says

Checked first, and one answer reshapes the whole Liquid Glass question.

**Flutter's Cupertino has not shipped Liquid Glass.** `cupertino_ui` 1.0,
published two days ago, is the existing widgets moved out of the SDK, not
rebuilt ones. The published roadmap is to rebuild `NavigationBar`, `TabBar`,
`Sheet`, `Dialog` and `ContextMenu` against the Liquid Glass spec *after* the
split. So there is no framework glass to adopt, and this app's shader-based
`liquid_glass_widgets` is not a stopgap standing in for something better that
already exists. It is the only route there is today. That is worth re-reading
when `cupertino_ui` ships its rebuild, and not before.

**`material_ui` and `cupertino_ui` 1.0 exist**, migrated with
`dart fix --apply --code=migrate_design_widgets`, with `MaterialUiCompatibilityBridge`
and `CupertinoUiCompatibilityBridge` covering dependencies that still import
the SDK copies. The SDK libraries are deprecated in the November stable. That
migration has since been done, in its own commit, and what it cost is written
up in `docs/flutter-3.47-migration.md`. It is not part of this review.

**The `.adaptive()` list is closed and short**: `Switch`, `Slider`,
`CircularProgressIndicator`, `RefreshIndicator`, `Checkbox`, `Radio`,
`AlertDialog`. Everything else that differs between platforms is a design
convention Flutter deliberately does not adapt for you, which is why
`powerbill_ui` carries its own `Platform*` widgets.

## What is already right

Worth stating, because it is most of the app and it makes the gaps legible:

* every loading spinner and both pull-to-refresh indicators use `.adaptive()`;
* the price alert switches use `SwitchListTile.adaptive` with
  `applyCupertinoTheme: context.isApple`;
* the date picker branches to a real `CupertinoDatePicker` on Apple
  (`build_context_extension.dart:192`), rather than shipping a Material dialog
  to iOS;
* `PlatformTile`, `PlatformIconButton`, `PlatformSliverAppbar`,
  `PlatformElevatedButton`, `PlatformOutlinedButton`, `PlatformTextButton`,
  `PlatformDraggableSheet` and `AdaptiveScrollView` are all used, between one
  and nine call sites each. None is dead;
* every snack bar goes through `GlassSnackBar`, which resolves the material at
  the call site because the overlay sits above the scope. That subtlety is
  documented where it matters;
* `GlassScope` gates glass on iOS **and** the setting **and** reduce-transparency
  **and** high contrast. The last two are the reason this passes an
  accessibility read rather than failing one;
* no raw `showDialog`, `PopupMenuButton`, `DropdownButton`, `TabBar` or
  `Drawer` anywhere. There is nothing shipping a Material modal to iOS.

## 1. The glass finding, checked on a device and mostly wrong

I wrote this up as "three screens frost a blank strip" and it does not survive
contact with a simulator. Recorded in full rather than quietly narrowed,
because the way it was wrong is the useful part.

The reasoning was sound as far as it went. `GlassAppBar` says screens must
extend the body behind it "or the glass has nothing to refract", and three of
the five that use it do not: `dashboard_view.dart:18`, `history_view.dart:19`
and `privacy_policy_screen.dart:51`, against `best_hours_view.dart:20` and
`compare_view.dart:16` which do.

What the device showed, on an iPhone 17 with the effect switched on:

* **the dashboard bar is a flat near-white pane** with a soft shadow, exactly
  as predicted;
* **so is Best hours**, which extends. At rest the two are indistinguishable;
* **History's content fits the viewport exactly** on this device, so it never
  scrolls, and nothing could pass under the bar whatever the flag says.

The flag only ever matters *mid-scroll*. At rest every screen looks like that,
including the ones doing it right, so "looks like a flat grey bar" is not a
defect that separates these three from the other two.

Worse for the original claim, the dashboard is deliberately not extended.
`ResponsiveDashboard` fills the viewport with
`SliverFillRemaining(hasScrollBody: false)` and wraps its column in
`SafeArea(top: false)`, with a comment saying the inset is "zero when the bar
reserves its own strip". Extending it would hand that column the bar's height
as a top inset it is written to ignore, and the price would slide under the
glass. The flag would be a regression there, not a fix.

What is left of the finding, and it is real but small: **History and the
privacy policy use `AdaptiveScrollView` and genuinely scroll on a shorter
screen, a 6-row month, or at a larger text size.** `AdaptiveScrollView` exists
precisely to turn the Scaffold's inset into scroll padding so content can pass
under the glass, and those two screens never give it the chance. That is a
consistency fix worth making, not a rendering bug worth leading with.

**The lesson, since this is the second time today.** The severity came from
reading a documented contract and finding call sites that break it, which
identifies a *structural* inconsistency reliably and says nothing about whether
anyone can see it. Every remaining finding below is structural, and none of
them is dressed up as a visual claim.

## 2. GDPR was the only screen with a plain Material bar

`gdpr_view.dart:19` uses `AppBar` where every other screen uses `GlassAppBar`.
On iOS with glass on it is the one screen whose chrome is solid, which reads as
an unfinished screen rather than a deliberate one.

Its body is a webview, so it is also the screen where extending the body behind
the bar has the most to gain and the most to get wrong. Same decision as 1, one
screen further.

## 3. Day Trend hand-rolled what `PlatformSliverAppbar` already does

`day_trend_view.dart:34` builds a raw `SliverAppBar` with its own glass wiring:
`pinned: glass`, transparent background, zero elevation, `glassFlexibleSpace`.

`PlatformSliverAppbar` exists, is used by Settings and Discover, and renders a
real `CupertinoSliverNavigationBar` on iOS. So Day Trend is the one scrolling
screen that shows a Material bar to an iOS user, and it carries a second copy
of the glass logic that will drift from the shared one.

It cannot simply be swapped: `PlatformSliverAppbar` takes no `flexibleSpace`,
and `CupertinoSliverNavigationBar` has no such slot at all, so the shared
widget needs to grow a glass-background path of its own for the Cupertino side.
That is the real fix and it is not a one-liner.

## 4. Seven raw Material buttons, and why swapping them was not free

| site | widget | shared equivalent |
|---|---|---|
| `history_view.dart:102` | `IconButton` | `PlatformIconButton` |
| `history_view.dart:113` | `IconButton` | `PlatformIconButton` |
| `policy_unavailable.dart:32` | `TextButton` | `PlatformTextButton` |
| `add_widget_steps.dart:37` | `FilledButton` | none that preserves the look |
| `analytics_consent_sheet.dart:55,59` | `OutlinedButton`, `FilledButton` | partial |
| `haptic_cue_sheet.dart:51,55` | `OutlinedButton`, `FilledButton` | partial |
| `system_state.dart:84` | `FilledButton` | none, and it is in `powerbill_ui` itself |

The `IconButton` and `TextButton` sites are straightforward.

`FilledButton` is not. `PlatformElevatedButton` renders `ElevatedButton` on
Material and `CupertinoButton` on iOS, so swapping a `FilledButton` for it
adapts iOS **and changes the Android design** from filled to elevated. That is
a visual change wearing a refactor's clothes, and the consent sheets are the
worst place to make one quietly: those two buttons are deliberately balanced so
neither is the obvious answer.

The honest fix is a `PlatformFilledButton` in `powerbill_ui` that keeps
`FilledButton` on Material and uses `CupertinoButton.filled` on iOS. New shared
API, so it wants agreeing rather than assuming.

## 5. The tab bar, and the widgets with no Cupertino equivalent at all

Three Material widgets were still Material on both platforms, and none of them
has a Cupertino counterpart to swap to. Where the framework offers nothing, the
answer is a class of our own rather than leaving the Material one in place.

**The tab bar.** This was written up as a deliberate divergence, on the grounds
that `CupertinoTabBar` would lose the glass pane. That was a false choice: the
pane wraps whatever bar goes inside it, so iOS can have its own bar *and* the
effect. `powerbill_tab_bars.dart` now builds both, and `PowerbillNavBar` keeps
only the pane and its insets. On iOS that is a real `CupertinoTabBar`, which
sizes its own glyphs, uses the platform tints and sets its labels in the system
font, none of which `NavigationBar` does however it is themed.

**`Card`.** There is no `CupertinoCard`, and the reason matters: Material's
card is an elevated surface with a shadow, while iOS groups content in a
rounded *unelevated* container filled with `secondarySystemGroupedBackground`,
separated from the page by fill rather than by shadow. `PlatformCard` builds
each properly, and takes `glass: true` for a card that sits over something
worth seeing. Off by default, unlike the chrome widgets: a translucent card
over a list is where the effect stops being legible.

**`Divider`.** No `CupertinoDivider` either. iOS separators are a true hairline
of one *physical* pixel in `CupertinoColors.separator`, which on a 3x screen is
a third of Material's weight, so a Material divider on iOS reads as a heavy
rule drawn by an app that does not know where it is. `PlatformDivider`
resolves the thickness from the device pixel ratio rather than hardcoding it.

**The snack bar**, which was left Material at first because iOS has no
equivalent convention and inventing one is a design decision rather than an
adaptation. Done now. `PlatformSnackBar` splits at the presenter rather than
inside a build method, because the two platforms are shown by different
machinery: a `ScaffoldMessenger` on Material, an overlay on iOS. Both need the
glass decision taken while the caller is still mounted, since neither the
messenger's overlay nor the root one sits below the scope, so `of` captures it
along with the handles and `show` can be called after an await, which is what
both callers do.

`CupertinoToast` is the iOS half: a capsule that rises, holds and fades, with
no action slot and no dismiss affordance, because the iOS convention for "that
happened" is something you read and ignore. Anything needing an answer is an
alert or an action sheet.

**Not seen rendering.** This is the one piece here with no screenshot behind
it. Its two triggers both resist a simulator: the report path opens Mail
successfully, so the failure message never fires, and the haptic fallback sits
behind a first-run prompt that kept winning the race in a driven run. It is
covered by `cupertino_toast_test` instead, which asserts that it arrives, holds
for its duration, reports only once it has actually left, and does not fire
after being taken off the tree. Worth a look by eye before anyone relies on
it.

## What was applied

Everything above except the tab bar, which stays as it is.

* **History and the privacy policy now extend the body behind the bar**
  (`GlassScope.isActiveIn`), so `AdaptiveScrollView` turns the inset into
  scroll padding and their content can pass under the pane. **The dashboard
  deliberately does not**, for the reason in section 1: its column is written
  for a reserved strip and would slide under the glass.
* **GDPR takes `GlassAppBar`**, so no screen is left on a plain Material bar.
* **Day Trend moved to `PlatformSliverAppbar`** and its hand-rolled glass went
  with it. On iOS it is now a real `CupertinoSliverNavigationBar` with a large
  title, over the system's own material, which is what the shared widget
  prefers to a blur the app painted. On Android nothing changes: every branch
  that read `glass` there was already false.
  `glassFlexibleSpace` had no other caller and is deleted.
* **`PlatformFilledButton` added** to `powerbill_ui`: `FilledButton` on
  Material, `CupertinoButton.filled` on iOS. It keeps the Material role
  identical, which `PlatformElevatedButton` would not have. Applied to
  `add_widget_steps`, `system_state` and both consent sheets, whose outlined
  halves moved to `PlatformOutlinedButton` at the same time.
* **The two History month arrows and the policy retry** moved to
  `PlatformIconButton` and `PlatformTextButton`.
* **`PlatformCard` and `PlatformDivider` added**, and the tab bar split into
  `powerbill_tab_bars.dart` so iOS gets a `CupertinoTabBar` inside the same
  glass pane. Seven call sites moved across. See section 5.

Checked on an iPhone 17 with the effect on: Day Trend renders the Cupertino
large-title bar, and the consent sheet's two buttons render as Cupertino
rather than Material.

