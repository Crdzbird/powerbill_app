# Flutter Production ProGuard Rules
# Last updated: May 2025

#---------------------------------------------------------------------------------
# CRITICAL: Play Core Libraries (App Bundle/Dynamic Features)
#---------------------------------------------------------------------------------

# Keep Play Core classes for dynamic feature modules and app bundles
-keep class com.google.android.play.core.splitcompat.** { *; }
-keep class com.google.android.play.core.splitinstall.** { *; }
-keep class com.google.android.play.core.tasks.** { *; }
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**

#---------------------------------------------------------------------------------
# General Settings
#---------------------------------------------------------------------------------

# Specify the optimization passes to be performed
-optimizations !code/simplification/arithmetic,!code/simplification/cast,!field/*,!class/merging/*
-optimizationpasses 5

# Keep source file names and line numbers for better stack traces
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Allow methods with the same signature, except for the return type, to get the same obfuscation name
-overloadaggressively

# Don't note about potentially skipped files when processing
-dontnote

#---------------------------------------------------------------------------------
# Flutter & Dart Specific
#---------------------------------------------------------------------------------

# Keep Flutter specific annotations & classes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.android.** { *; }
-keep class io.flutter.embedding.engine.** { *; }

# Prevent Flutter engine classes from being renamed
-keep class com.google.android.gms.** { *; }

# Preserve Dart entry points
-keepclasseswithmembers class * {
    native <methods>;
}

#---------------------------------------------------------------------------------
# Kotlin Specific
#---------------------------------------------------------------------------------

# Kotlin specific rules (if your app uses Kotlin)
-keep class kotlin.** { *; }
-keep class kotlin.Metadata { *; }
-dontwarn kotlin.**
-keepclassmembers class **$WhenMappings {
    <fields>;
}
-keepclassmembers class kotlin.Metadata {
    public <methods>;
}
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkParameterIsNotNull(java.lang.Object, java.lang.String);
}

#---------------------------------------------------------------------------------
# Serialization/Deserialization
#---------------------------------------------------------------------------------

# Keep serializable classes (common in Flutter/Dart models)
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# JSON serialization (for common JSON libraries)
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

#---------------------------------------------------------------------------------
# Third-Party Libraries
#---------------------------------------------------------------------------------

# SQLite
-keep class org.sqlite.** { *; }
-keep class org.sqlite.database.** { *; }

# OkHttp
-dontwarn okhttp3.**
-dontwarn okio.**
-keep class okhttp3.** { *; }
-keep interface okhttp3.** { *; }

# Retrofit (for API calls)
-dontwarn retrofit2.**
-keep class retrofit2.** { *; }
-keepattributes Signature
-keepattributes Exceptions

# Firebase (if used)
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Google Play Services (often used with Firebase)
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# Play Core Library (for App Bundles and Dynamic Delivery)
-keep public class com.google.android.play.core.splitcompat.SplitCompatApplication { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallException { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallManager { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallManagerFactory { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallRequest$Builder { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallRequest { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallSessionState { *; }
-keep public class com.google.android.play.core.splitinstall.SplitInstallStateUpdatedListener { *; }
-keep public class com.google.android.play.core.tasks.OnFailureListener { *; }
-keep public class com.google.android.play.core.tasks.OnSuccessListener { *; }
-keep public class com.google.android.play.core.tasks.Task { *; }

# Facebook (if used)
-keep class com.facebook.** { *; }
-dontwarn com.facebook.**

# Crashlytics (for crash reporting)
-keepattributes *Annotation*
-keep class com.crashlytics.** { *; }
-dontwarn com.crashlytics.**

# AndroidX libraries
-keep class androidx.** { *; }
-keep interface androidx.** { *; }
-keep public class * extends androidx.**
-dontwarn androidx.**

#---------------------------------------------------------------------------------
# JavaScript Interface
#---------------------------------------------------------------------------------

# Protect JavaScript interface methods
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

#---------------------------------------------------------------------------------
# Reflection
#---------------------------------------------------------------------------------

# Classes that might use reflection
-keepattributes InnerClasses, EnclosingMethod

# For native methods, see http://proguard.sourceforge.net/manual/examples.html#native
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep setters in Views so that animations can still work.
-keepclassmembers public class * extends android.view.View {
   void set*(***);
   *** get*();
}

#---------------------------------------------------------------------------------
# Enums
#---------------------------------------------------------------------------------

# Preserve enums - they need special handling
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

#---------------------------------------------------------------------------------
# Parcelable
#---------------------------------------------------------------------------------

# Preserve Parcelable implementations (widely used in Android)
-keep class * implements android.os.Parcelable {
  public static final android.os.Parcelable$Creator *;
}

#---------------------------------------------------------------------------------
# Keep R classes
#---------------------------------------------------------------------------------

# Keep the R class and its inner classes
-keep class **.R
-keep class **.R$* {
    <fields>;
}

#---------------------------------------------------------------------------------
# WebView
#---------------------------------------------------------------------------------

# Keep WebView JavaScript interface
-keepclassmembers class * extends android.webkit.WebViewClient {
    public void *(android.webkit.WebView, java.lang.String, android.graphics.Bitmap);
    public boolean *(android.webkit.WebView, java.lang.String);
}
-keepclassmembers class * extends android.webkit.WebViewClient {
    public void *(android.webkit.WebView, java.lang.String);
}

#---------------------------------------------------------------------------------
# Uncomment if you have specific models to keep
#---------------------------------------------------------------------------------

# Uncomment and modify to keep your model classes
# -keep class com.yourcompany.app.models.** { *; }

#---------------------------------------------------------------------------------
# Keep BuildConfig (often used in Flutter apps)
#---------------------------------------------------------------------------------

-keep class **.BuildConfig { *; }
#---------------------------------------------------------------------------------
# Play Integrity
#---------------------------------------------------------------------------------
# The API is reached through Play Services, which resolves the provider and the
# response types reflectively. R8 cannot see those edges, so the classes look
# unused and get stripped — and the failure only shows at runtime, on a device,
# as an attestation that always returns null.
-keep class com.google.android.play.core.integrity.** { *; }
-keep interface com.google.android.play.core.integrity.** { *; }
-dontwarn com.google.android.play.core.integrity.**

# The bridge is reached from Dart over a method channel, never from Kotlin, so
# nothing in the app references it and R8 would remove it outright.
-keep class ni.devotion.powerbill.PlayIntegrityBridge { *; }
-keep class ni.devotion.powerbill.MainActivity { *; }
