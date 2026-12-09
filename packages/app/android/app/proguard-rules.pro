# R8 rules for the release build.
#
# Deliberately short. AndroidX, Firebase, Play services, Flutter and every
# plugin ship their own consumer rules, which R8 applies on top of these. The
# file this replaces kept whole namespaces (androidx.**, com.google.firebase.**,
# com.google.android.gms.**, kotlin.**, io.flutter.**), which stopped R8 from
# removing or renaming most of the code in the app: 16.7 MB of dex in a 23 MB
# APK. Add a rule here only for a class reached by reflection that its own
# library does not already keep, and say which call reaches it.

# Every renamed class goes into one unnamed package, so the dex reveals nothing
# of the original package structure and its names stay as short as possible.
-repackageclasses ''
-allowaccessmodification

# Crash reports need file and line numbers to be readable. The Crashlytics
# Gradle plugin uploads the mapping file, so names are restored server side
# while the shipped app stays obfuscated.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Play Integrity resolves its provider and response types through Play
# services by reflection. Without these the classes look unused, get removed,
# and attestation fails only at runtime, on a device, by returning null.
-keep class com.google.android.play.core.integrity.** { *; }
-keep interface com.google.android.play.core.integrity.** { *; }
-dontwarn com.google.android.play.core.integrity.**

# Flutter's embedding references deferred components classes from Play Core,
# which this app does not use or ship.
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**

# home_widget 0.10 registers Glance widget previews every time an engine
# attaches, and its updateWidgetPreview call does the same on request. Both
# only act on Glance receivers. This app's widget is RemoteViews and Dart never
# calls updateWidgetPreview, so both calls are removed, and with them every
# path from the plugin into Glance, Compose and DataStore.
-assumenosideeffects class es.antonborri.home_widget.HomeWidgetPreviews {
    public final void registerAll(android.content.Context);
    public final java.lang.Object update(android.content.Context, java.lang.Class, kotlin.coroutines.Continuation) return null;
}
