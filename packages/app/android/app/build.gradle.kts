import java.io.FileInputStream
import java.util.Properties
import com.google.firebase.crashlytics.buildtools.gradle.CrashlyticsExtension
import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val localProperties = Properties()
val localPropertiesFile = rootProject.file("local.properties")
if (localPropertiesFile.exists()) {
    localPropertiesFile.reader(Charsets.UTF_8).use { localProperties.load(it) }
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

android {
    namespace = "ni.devotion.powerbill"
    // Pinned ahead of flutter.compileSdkVersion (36 on Flutter 3.44):
    // permission_handler_android 14 requires callers to compile against 37+.
    // compileSdk only controls which APIs are available at compile time; it is
    // independent of targetSdk (runtime behaviour) and minSdk (install range).
    compileSdk = 37
    ndkVersion = "29.0.13113456"

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    sourceSets["main"].java.srcDirs("src/main/kotlin")

    buildFeatures {
        buildConfig = true
    }

    androidResources {
        localeFilters += listOf(
            "ar", "ca", "de", "en", "es", "eu", "fr", "gl", "it",
            "nl", "pl", "pt", "ro", "ru", "sv", "uk", "zh",
        )
    }

    defaultConfig {
        applicationId = "ni.devotion.powerbill"
        // Zero means "not configured", which the bridge treats as a device
        // that cannot prove itself rather than as an error.
        buildConfigField(
            "long",
            "PLAY_INTEGRITY_PROJECT_NUMBER",
            "${project.findProperty("playIntegrityProjectNumber") ?: "0"}L",
        )
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            val keystorePath = System.getenv("ANDROID_KEYSTORE_PATH")
            if (keystorePath != null) {
                storeFile = file(keystorePath)
                keyAlias = System.getenv("ANDROID_KEYSTORE_ALIAS")
                keyPassword = System.getenv("ANDROID_KEYSTORE_PRIVATE_KEY_PASSWORD")
                storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD")
            } else {
                keyAlias = keystoreProperties["keyAlias"] as String?
                keyPassword = keystoreProperties["keyPassword"] as String?
                storeFile = (keystoreProperties["storeFile"] as String?)?.let { file(it) }
                storePassword = keystoreProperties["storePassword"] as String?
            }
        }
    }

    // Extract native libraries onto the filesystem at install time
    // (extractNativeLibs=true). The drift/sqlite3 native asset ships a
    // 16 KB-page-aligned libsqlite3.so, but loading it directly from the APK
    // (the AGP default since API 23) requires the APK itself to be 16 KB
    // zip-aligned, which fails to dlopen on some devices, crashing the app at
    // database open before the splash clears.
    // Extracting the .so sidesteps the APK-alignment requirement entirely.
    packaging {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    flavorDimensions += "default"
    productFlavors {
        create("production") {
            dimension = "default"
            applicationIdSuffix = ""
            manifestPlaceholders["appName"] = "Power Bill"
        }
        create("staging") {
            dimension = "default"
            applicationIdSuffix = ".stg"
            manifestPlaceholders["appName"] = "[STG] Power Bill"
        }
        create("development") {
            dimension = "default"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "[DEV] Power Bill"
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
            configure<CrashlyticsExtension> {
                mappingFileUploadEnabled = true
            }
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

// The `compilerOptions` DSL, not `kotlinOptions`. The latter is deprecated in
// Kotlin 2.4 and the deprecation is reported as an error, so this is the
// migration rather than a preference.
kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_17)
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:2.4.21")
    implementation("com.google.android.play:integrity:1.6.0")
    implementation("com.google.android.play:app-update:2.1.0")
    implementation("com.google.android.gms:play-services-wearable:20.0.1")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.json:json:20260814")
}
