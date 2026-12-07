import java.io.FileInputStream
import java.util.Properties
import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

val localProperties = Properties().apply {
    rootProject.file("local.properties").takeIf { it.exists() }
        ?.reader(Charsets.UTF_8)?.use { load(it) }
}

val keystoreProperties = Properties().apply {
    rootProject.file("key.properties").takeIf { it.exists() }
        ?.let { FileInputStream(it) }?.use { load(it) }
}

/**
 * The phone release this watch app ships with.
 *
 * Flutter writes it into local.properties when it builds the phone app. A
 * build of the watch app alone has no phone build before it to do that, so it
 * passes -Ppowerbill.versionCode and -Ppowerbill.versionName, which win over
 * whatever an earlier build left there.
 */
val phoneVersionCode = providers.gradleProperty("powerbill.versionCode").orNull
    ?: localProperties.getProperty("flutter.versionCode") ?: "1"
val phoneVersionName = providers.gradleProperty("powerbill.versionName").orNull
    ?: localProperties.getProperty("flutter.versionName") ?: "1.0.0"

val wearVersionCodeOffset =
    providers.gradleProperty("powerbill.wearVersionCodeOffset").get().toInt()

android {
    namespace = "ni.devotion.powerbill.wear"
    compileSdk = 37

    defaultConfig {
        applicationId = "ni.devotion.powerbill"
        minSdk = 30
        targetSdk = 36
        versionCode = wearVersionCodeOffset + phoneVersionCode.toInt()
        versionName = phoneVersionName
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

    flavorDimensions += "default"
    productFlavors {
        create("production") {
            dimension = "default"
            applicationIdSuffix = ""
            manifestPlaceholders["appName"] = "PowerBill"
        }
        create("staging") {
            dimension = "default"
            applicationIdSuffix = ".stg"
            manifestPlaceholders["appName"] = "[STG] PowerBill"
        }
        create("development") {
            dimension = "default"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "[DEV] PowerBill"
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
        }
    }

    buildFeatures {
        compose = true
    }

    androidResources {
        localeFilters += listOf(
            "ar", "ca", "de", "en", "es", "eu", "fr", "gl", "it",
            "nl", "pl", "pt", "ro", "ru", "sv", "uk", "zh",
        )
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_17)
    }
}

dependencies {
    implementation("androidx.activity:activity-compose:1.13.0")
    implementation("androidx.wear.compose:compose-material3:1.7.2")
    implementation("androidx.wear.compose:compose-foundation:1.7.2")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.11.1")
    implementation("androidx.wear.tiles:tiles:1.6.2")
    implementation("androidx.wear.protolayout:protolayout:1.4.2")
    implementation("androidx.concurrent:concurrent-futures:1.3.0")
    implementation("androidx.wear.watchface:watchface-complications-data-source-ktx:1.3.0")
    implementation("com.google.android.gms:play-services-wearable:20.0.1")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-play-services:1.11.0")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.json:json:20260814")
}
