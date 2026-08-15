# Moving to Flutter 3.47

## Where the project actually is

| | was | is now |
|---|---|---|
| Flutter | 3.44.8 | **3.47.0** stable, released 2026-08-11 |
| Dart | 3.12 | **3.13.0** |
| declared floor | `sdk: ^3.12.0`, `flutter: ">=3.44.0"` | `sdk: ^3.12.0`, `flutter: ">=3.47.0"` |
| Xcode | | 26.6 |
| Android SDK | | 37.0.0, AGP 9.3.1, Kotlin 2.4.10, Gradle 9.6.1 |

There is no 3.45 or 3.46 stable. Stable ships quarterly now, so 3.44 to 3.47 is
one hop, not three, and the breaking-change list is correspondingly short.

The Flutter floor has been raised to 3.47 as part of this, in all four
packages that declared one, and added to `daltonism`, which is the package that
now genuinely requires it. Two of those four still said `>=1.17.0`, the Very
Good CLI default, which is the same kind of untrue declaration commit 641bfd0
was written to remove.

The Dart floor stays at `^3.12.0`, deliberately. See the last section.

## What already works

Checked on 3.47 rather than assumed, all of it today:

* `make test`, all 13 packages, green;
* `flutter analyze`, no issues;
* `dart fix --dry-run`, nothing to fix, so no deprecated API is in use;
* `flutter doctor`, no issues;
* iOS simulator build, launch against production data, and a full driven
  walkthrough through every screen;
* `flutter build apk --debug --flavor development`, built in 188s with
  warnings but no errors.

So this is not a firefight. One latent bug is fixed below, two items are queued
with deadlines, and the rest is housekeeping.

## 1. The colour-vision shader flips its own texture on OpenGL ES

Real, fixed, and less urgent than it first looked. The severity is written out
below because the first pass of this document got it wrong.

`packages/daltonism/shaders/daltonism.frag` compensates by hand for a flip the
engine used to need:

```glsl
vec2 uv = FlutterFragCoord().xy / uSize;
#ifdef IMPELLER_TARGET_OPENGLES
  uv.y = 1.0 - uv.y;
#endif
```

Impeller's OpenGL ES backend now stores render-to-texture content top-down,
the same way Metal and Vulkan always did. The compensation is no longer a
compensation, it is a flip, and a shader that still does it renders the image
upside down. This landed in 3.46.0-0.1.pre and reached stable in 3.47.

**Who sees it, checked rather than assumed.** Nobody, today. The shader is
mounted by `DaltonismAnimatedFilter`, `DaltonismImageFilter` and
`DaltonismDebugOverlay`, and PowerBill mounts none of them: the colour-vision
setting recolours the scheme in Dart, through `colorBlindnessColorScheme` and
`ColorSubstitution`, which is what the Features screen means by "recolours the
price bands". The three widgets are exported package API with no caller here.

Verified on the backend in question rather than from the release notes. An
Android emulator forced onto OpenGL ES with
`io.flutter.embedding.android.ImpellerBackend=opengles`, confirmed by
`Using the Impeller rendering backend (OpenGLES)` in logcat, renders the app
the right way up with Protanopia selected. Sampling the same regions with the
setting on and off moves the colours by under 3 of 255, which is a palette
that has not changed much rather than a simulation matrix, and is the evidence
that the shader is not in the pipeline at all.

So this was latent, not shipping. It stays latent exactly as long as nobody
reaches for those widgets, which is not a guarantee worth relying on, and the
fix costs three lines.

`daltonism_shader_test.dart` checks the uniform layout, which is worth having
and is not this. Nothing asserted orientation, and nothing in `flutter test`
can: that environment renders through neither Metal nor OpenGL ES, so
`IMPELLER_TARGET_OPENGLES` is never defined and a golden would have looked
identical before and after the engine changed. The guard added instead is a
source check, `packages/daltonism/test/shader_orientation_test.dart`, in the
same spirit as the app's `ios_banding_contract_test`.

**Done**: the three lines are gone and the floor is raised, which is what makes
deleting them correct. If that floor ever drops below 3.47 again, the guarded
form from the migration guide is what to restore instead:

```glsl
#if defined(IMPELLER_TARGET_OPENGLES) && !defined(IMPELLER_OPENGLES_UNFLIPPED_DEPRECATED)
  uv.y = 1.0 - uv.y;
#endif
```

The two are one decision, so `shader_orientation_test.dart` asserts both: no
manual flip in the shader, and `flutter: ">=3.47.0"` in the pubspec beside it.
Changing either alone makes the other a lie.

## 2. The ListTile assertion, already fixed

Recorded because it belongs to this migration rather than to the work it was
found in. Settings threw `ListTile background color or ink splashes may be
invisible` six times a visit, which is the 3.44 breaking change
[list-tile-color-warning]. `SettingsSection` wrapped its rows in a
`DecoratedBox`, so every row painted its ripple onto the page behind and taps
landed with no feedback.

Fixed today by moving the colour onto a `Material`, which is the documented
preferred migration rather than the wrap-in-`Material` fallback. Nothing left
to do; it is here so the next reader knows it was not incidental.

## 3. Material and Cupertino as standalone packages

**Done.** `material_ui` 1.0.0 and `cupertino_ui` 1.0.0, both from flutter.dev.
`dart fix --apply --code=migrate_design_widgets` rewrote 181 imports across 172
files, and no SDK `package:flutter/material.dart` or
`package:flutter/cupertino.dart` import is left anywhere in the workspace.

The import rewrite was the easy half. Three things it does not do:

* **it writes `material_ui: any` into every pubspec that needed it**, appended
  to the end of the dependency block rather than sorted into it. Five packages,
  now `^1.0.0` and in alphabetical order;
* **it leaves the imports unsorted**, because it substitutes in place. 95
  `directives_ordering` complaints, fixed with
  `dart fix --apply --code=directives_ordering`;
* **it does not touch localisation**, which is where the real trap is.

### The localisation trap

`material_ui` ships its own `MaterialLocalizations` and its own
`GlobalMaterialLocalizations`, and `cupertino_ui` does the same. The widgets
look up *those* types. `flutter gen-l10n` still writes
`AppLocalizations.localizationsDelegates` against `flutter_localizations`,
which supplies the SDK's, and the SDK's does not satisfy them:

```
A MaterialLocalizations delegate that supports the ar locale was not found.
```

Every locale, not only Arabic, and only at runtime. Nothing about the
generated list looks wrong until a widget asks it for a string. Four tests in
`localized_a11y_test` caught it; `flutter analyze` did not, and a build would
have shipped it.

The generator is not going to stop emitting that import while
`flutter_localizations` is still an SDK package, so the list is hand-written
now in `powerbill_l10n/src/localizations_delegates.dart` as
`powerbillLocalizationsDelegates`, and all 14 call sites use it instead of the
generated one. `powerbill_l10n` re-exports `GlobalMaterialLocalizations` from
`material_ui` and `GlobalCupertinoLocalizations` from `cupertino_ui` to match.
`GlobalWidgetsLocalizations` still comes from `flutter_localizations`: there is
no widgets library to split out, and `material_ui` imports it from the same
place.

Verified beyond the suite: the APK builds, and the app runs on an iOS simulator
against production data with the glass chrome intact and nothing in the log.

## 4. Built-in Kotlin, blocked on three plugins

Android is further along than expected: AGP 9.3.1, Kotlin 2.4.10 and Gradle
9.6.1 are already in place, and the Flutter migrator has already written
`android.builtInKotlin=false` and `android.newDsl=false` into
`packages/app/android/gradle.properties`. So the opt-out is deliberate and
recorded, not an oversight.

The build says what is left:

```
WARNING: Your app uses the following plugins that apply Kotlin Gradle Plugin (KGP):
  firebase_analytics, home_widget, in_app_review
Future versions of Flutter will fail to build if your app uses plugins that apply KGP.
```

The app's own side is three lines: drop `id "kotlin-android"` from
`android/app/build.gradle`, drop the `kotlinOptions` block, and add

```groovy
kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}
```

But `android.builtInKotlin=true` cannot be set until all three plugins ship a
version that has migrated, so doing the app half now buys nothing and risks
confusing the next person into thinking it is done. No deadline is published
beyond "a future version of Flutter".

**Nobody has to watch the changelogs.** `make kotlin-check` resolves the
current versions and reads the Gradle files in the resolved source, which is
what actually decides this rather than what a release note claims. It prints
the exact edit list when it flips to ready, and it runs on every pull request
as the `kotlin-readiness` job, `continue-on-error` so that being blocked never
fails anyone's build. The dependency bump that clears it will therefore be
visible on the pull request that makes it, rather than found months later by a
build that has stopped warning and started failing.

As of the last run: `firebase_analytics` 12.4.6, `home_widget` 0.9.3 and
`in_app_review` 2.0.12 all still apply KGP.

## 5. Housekeeping

* **Every `analysis_options.yaml` grew an `analyzer.exclude` block**, all 23 of
  them, written by the tool on each `flutter build` and `flutter test`. It
  lists `build/**` and every platform directory. Reverting it is pointless
  because the next command writes it back, so the only real choice is to commit
  it. It is additive rather than destructive: the root file already had a
  hand-written exclude list with a comment explaining it, and the tool merged
  into that list instead of replacing it. It also silences the
  `Couldn't read file .../build/ios/SourcePackages/...` warnings that
  `flutter analyze` had been printing. Commit it as its own change so 23 files
  of tool output do not ride along inside something else.

* **`pubspec.lock` moved.** The SDK bump pulled `vector_math` 2.2.0 to 2.4.2 and
  `test_api` 0.7.11 to 0.7.12, on top of the `integration_test` entries the
  video work added. Commit it; a lock that does not match the SDK is how the
  next machine gets a different resolution.

* **Five direct dependencies are upgradable** and none is held back by a
  constraint: `flutter_local_notifications` 22.3.0, `go_router` 17.5.0,
  `liquid_glass_widgets` 0.29.5, `permission_handler` 13.0.1, `build_runner`
  2.16.0. Separate commit, run the suite after.

* **macOS deployment target is 10.15**, and 3.47 raised the minimum to 12.
  `tool/release.sh` builds an aab and an ipa and nothing else, so this only
  bites whoever next runs `flutter build macos`. Raise it to 12 when someone
  needs that target.

* **`.metadata` still names revision `d211f42`.** Cosmetic, read only by
  `flutter migrate`.

## Deliberately not raising the Dart floor

`sdk: ^3.12.0` should stay where it is for now, and this is a decision rather
than an omission.

Dart 3.13 changes `dart format`: at language version 3.13 or above, parameter
lists and expressions can take block formatting. Raising the floor raises the
language version, which reformats the tree the first time anyone runs the
formatter, in the same way that 3.12 made 156 constructors newly lintable and
churned them in commit 641bfd0. It also enables primary constructors, which is
a thing to adopt on purpose, not to inherit.

Both are worth having. Neither is worth having by accident, in a commit about
something else.

## Checked and not applicable

Verified against the source rather than skipped:

| change | why it does not apply |
|---|---|
| `IconData` marked `final` | nothing subclasses or implements it |
| `cacheExtent` / `cacheExtentStyle` deprecated | not used |
| `onReorder` deprecated | not used |
| `TextInputConnection.setStyle` deprecated | not used |
| semantics `header` / `headingLevel` behaviour | neither is used |
| `NetworkInterface.addresses` return type | `dart:io` networking is not used |
| `JSFunction` / `JSExportedDartFunction` generics | no `dart:js_interop` |
| `avoid_private_typedef_functions`, `one_member_abstracts` deprecated | neither lint is enabled |
| UIScene adoption | already migrated by hand, see `ios/Runner/AppDelegate.swift` |
| iOS minimum raised 13 to 15 | the project is already on 16.0 |
| windowing API renames, `EnableTransparentWindowBackground` | no Windows or Linux target |

## Order, and why

1. **The shader**, with the floor decision that goes with it. Latent rather
   than urgent, but it is one file and it is done.
2. **The guard against it coming back.** A source check, since no test
   environment can see the orientation itself.
3. **`pubspec.lock` and the `analysis_options.yaml` question.** Small, and they
   are already sitting in the working tree.
4. **The five dependency bumps.** Own commit, suite after.
5. **`migrate_design_widgets`.** Own commit, nothing else in it, before
   November.
6. **Built-in Kotlin**, when firebase_analytics, home_widget and in_app_review
   have all shipped it.

Steps 1 to 4 are an afternoon. Step 5 is mechanical but wants a quiet diff.
Step 6 is not ours to schedule.
