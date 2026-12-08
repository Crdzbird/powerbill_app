# PowerBill on the wrist

The Swift is written, compiles against the watchOS 26.5 SDK, and is committed
under `packages/app/ios/PowerbillWatch/`. What is not done is creating the two
Xcode targets that build it, and that step has to happen in Xcode.

## Why the targets are not scripted

`Runner.xcodeproj` uses `PBXFileSystemSynchronizedRootGroup`, an object type
recent Xcode writes and the `xcodeproj` gem does not understand:

    xcodeproj 1.23.0
    -> uninitialized constant PBXFileSystemSynchronizedRootGroup

Adding a plain file to an existing target by editing `project.pbxproj` is four
well-understood entries and has been done here several times. Adding a whole
application target is not: it needs a `PBXNativeTarget`, a product reference, a
build-configuration list, an embed phase on Runner, a target dependency and a
scheme. Hand-forging that into a format the tooling cannot parse, against a
project that currently builds, is a bad trade for something Xcode does
correctly from a template in about a minute.

## What to do in Xcode

**File > New > Target > watchOS > App**, named `PowerbillWatch`.

Then, in the new target's settings:

1. **Bundle identifier** must be `ni.devotion.powerbill.watchkitapp`. Case
   matters and the prefix must be exactly the iOS app's identifier. The
   abandoned project at `packages/PowerBill` had it as
   `ni.devotion.PowerBill.watchkitapp`, which would not have paired.
2. Delete the template's `ContentView.swift` and `PowerbillWatchApp.swift`.
3. Add the committed files to the target: `PowerbillWatchApp.swift`,
   `WatchPriceView.swift`, `WatchLink.swift`, `WatchDay.swift`.

**File > New > Target > watchOS > Widget Extension**, named
`PowerbillComplication`, with the watch app as its host.

4. Bundle identifier `ni.devotion.powerbill.watchkitapp.PowerbillComplication`.
5. Delete the template's sources.
6. Add `PowerbillComplication.swift`, `ComplicationView.swift`, and
   **`WatchDay.swift` again**: it is compiled into both, the way
   `CheapestWindowAttributes.swift` is shared between the phone app and its
   widget extension.

`packages/PowerBill/` can then be deleted. It is an empty Xcode template from a
separate project, it cannot ship in the same submission, and it carries
per-developer `xcuserdata` that should never have been committed.

## Why the watch is not fed by the App Group

It cannot be. An App Group is shared between an app and its extensions on one
device and one file system. A watch app is a separate installation on separate
hardware, so nothing it does can read what the phone wrote.

The day is sent instead, over `WCSession.updateApplicationContext`: latest
state wins, delivery happens in the background, and a watch that was off or out
of range gets the newest day when it comes back rather than a queue of stale
ones. The phone sends the identical string it stores for the home-screen
widget, so the two can never disagree about what a day was.

`WatchLink` stores every payload it accepts, because the complication renders
in its own process minutes or hours later with no chance to ask anybody for
anything.

## What is still unverified

The Swift compiles and the phone half is in the built app: the channel name is
in `Runner.debug.dylib` and the Dart side has tests. Nothing here has run on a
watch, or on a watch simulator, because there is no target to build yet.

## Wear OS

The Android watch app is the `:wear` module in `packages/app/android/wear`,
Kotlin and Compose for Wear OS, minSdk 30. It shows what the Apple Watch app
shows: the price now with its band, and the cheapest interval still to come,
plus a tile and a short text complication.

It shares the phone app's application id and flavors, because the Wearable
Data Layer only connects a phone app and a watch app with the same package
name and signing key. A development phone build pairs with a development
watch build, and so on.

The day travels the same way it does to the Apple Watch: the phone's
`WatchLink.publish` hands over the home screen widget payload, already
translated. On Android, `WatchBridge.kt` puts it on the Data Layer at
`/powerbill/day`, latest wins. On the watch, `DayListenerService` receives it
even with the app closed, keeps it, and redraws the tile and the complication.
Opening the app also pulls the newest item, which covers a fresh install.

Build and install the development watch app:

    cd packages/app/android && ./gradlew :wear:assembleDevelopmentDebug
    adb -s <watch serial> install -r ../build/wear/outputs/apk/development/debug/wear-development-debug.apk

### Releasing on Play

`make production-android` (and `make production`) builds the watch bundle
right after the phone bundle, with `tool/wear_release.sh`, and prints both
paths:

    aab   packages/app/build/app/outputs/bundle/productionRelease/app-production-release.aab
    wear  packages/app/build/wear/outputs/bundle/productionRelease/wear-production-release.aab

The version is passed to the wear module as `-Ppowerbill.versionName` and
`-Ppowerbill.versionCode`, so the watch bundle is right whether or not the
phone bundle was built first. `make wear-release` builds it on its own that
way, for a change to the watch app alone; it still goes up beside the phone
bundle of the same version. Both sign with the same release config, the
`ANDROID_KEYSTORE_*` variables or `key.properties`.

Before it finishes, `tool/check_bundles.sh` compares the two bundles and
fails the release when they would not ship together: a different application
id or signing certificate (the watch would install and never hear from the
phone), a different version name, a watch version code that is not the
phone's plus the offset, or a watch bundle that does not declare
`android.hardware.type.watch`. It needs only the Android SDK and a JDK.

The watch app's version code is never the phone's. Play takes each version
code once per listing, across every form factor, so release 1.2.0 (14) is
phone 14 and watch 1000014. The offset is `powerbill.wearVersionCodeOffset` in
`packages/app/android/gradle.properties`, and it may only ever go up.

Both bundles go to the one PowerBill listing; there is no second app in Play
Console. The watch bundle goes to the Wear OS form factor:

1. Once only: add Wear OS under Test and release, Advanced settings, Form
   factors. Play then wants Wear OS screenshots on the store listing and
   reviews the watch app against the Wear OS quality guidelines before it is
   offered on watches.
2. Each release: upload the phone bundle to the phone release as always. Then
   switch the track to Wear OS only, create a release on the same track
   (internal, closed or production) and upload the wear bundle there.

The two releases are reviewed and rolled out separately. A watch release can
wait for its phone release, but should not go out ahead of it: the watch
shows only what the phone sends.
