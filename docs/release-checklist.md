# The pass before a submission

Run this on erased devices. Both defects that made this branch necessary only
existed on a clean install, and every asset and every green test suite missed
them because nothing anybody used was ever clean.

`make test` and `make analyze` are the floor, not this. This is what they
cannot see.

## What was walked, 23 August 2026

Production flavour, `lib/main_production.dart`, on an erased iPhone 17 Pro Max
and an erased iPad Pro 13 inch.

### The shipping build

- [x] `flutter build ios --release --no-codesign --flavor production`, with
      obfuscation, compiles. 45.3 MB.
- [x] `OneSignalLocation.framework` is not in it, and `Info.plist` carries no
      `NSLocation` key. Checked in the release device build rather than the
      simulator one, because that is the build that gets validated.
- [x] `PowerbillWidget.appex/Metadata.appintents` holds both Siri phrases and
      all three intents.

### First run

- [x] One sheet, not two. Declining lands on the price.
- [x] Prices load on both devices with no cache to fall back on.

### Every screen

- [x] Dashboard, Best hours, Charge, Compare, History, a past day, Settings,
      the series picker, Features.
- [x] History on a fresh install shows the whole published month, not the one
      day launch cached. This is the defect that started the branch.
- [x] The previous month shows exactly the two days the service holds and
      computes its summary from them.
- [x] A day opened from the calendar is titled with its own date.

### Notifications

- [x] Switching an alert on asks permission, and switching it off again leaves
      the screen in the state it started in.

### The widget

- [x] Found in the gallery by name, added to the home screen, and showing the
      current hour with the day's shape.

### The log

- [x] 2479 lines across both devices. No unhandled exception, no
      `RenderFlex overflowed`, no `EXCEPTION CAUGHT`.

## What this pass could not check

Recorded rather than quietly skipped, because a checklist that hides its holes
is worse than a short one.

- **The evening.** The simulator follows the host clock, so the path where
  Best hours reaches for tomorrow was not walked on a device. It is covered by
  a test that injects the clock, and that test fails against the old code.
- **A real device.** The simulator refuses both release and profile builds, so
  the walk used a debug build of the production flavour. The release build was
  verified to compile and inspected, not run.
- **Siri.** The phrases are in the shipped metadata, and asking Siri needs a
  device.
- **The phrases are English only.** There is no `AppShortcuts.strings`, so a
  Spanish Siri matches none of them, and Spain is the market. Worth fixing.

## One thing this pass found

The widget prints the price **before tax** with no qualifier. The app shows
both figures everywhere and says so in the listing, so a household comparing
the widget against the screen sees two different numbers for the same hour and
nothing explaining why. The widget has room for a word. Not a rejection risk,
and not fixed here, but it contradicts the one thing the app is most careful
about.

## A thing that looked like a defect and was not

Compare shows the peninsula and the Ceuta y Melilla series with identical
figures, which reads as the backend serving one series under both codes.
Checked against the API over all 600 published intervals: 68 differ, and they
differ **on every weekday and never at a weekend**. That is exactly right for
2.0TD, where a weekend is entirely off-peak and the territorial difference has
nowhere to show. It was a Sunday. Do not raise it again without checking a
weekday first.
