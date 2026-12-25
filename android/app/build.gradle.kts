import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// `flutter run` on a PC emulator (x86_64) asks for android-x64 only. Keep the
// arm64-only packaging for every other build, phones and releases included.
val forX64Emulator = project.findProperty("target-platform") == "android-x64"

// Release signing key: android/key.properties (git-ignored) names the
// keystore and its passwords. Without it, release builds use the debug key.
// Google sign-in only accepts an APK signed with the key whose SHA-1 is
// registered for the Android OAuth client, so keep using the same keystore.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

android {
    namespace = "com.toeflmaster.toefl_master"
    // flutter_local_notifications and androidx.core 1.19 need API 37 to
    // compile against. targetSdk, which changes runtime behaviour, stays.
    compileSdk = maxOf(flutter.compileSdkVersion, 37)
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // The daily reminder (flutter_local_notifications) needs it.
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.toeflmaster.app"
        // The offline analysis pack runtime (LiteRT-LM) needs Android 11+ on arm64.
        minSdk = 30
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        if (!forX64Emulator) {
            ndk {
                abiFilters += listOf("arm64-v8a")
            }
        }
    }

    // Some plugins ship libraries for every ABI. Keep arm64 only, so that
    // Android does not install the app on phones the AI runtime cannot use.
    // On an x86_64 emulator the offline analysis pack is unavailable and the
    // rubric feedback is used instead.
    if (!forX64Emulator) {
        packaging {
            jniLibs {
                excludes += listOf("lib/armeabi-v7a/**", "lib/x86/**", "lib/x86_64/**")
            }
        }
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(
                if (keystorePropertiesFile.exists()) "release" else "debug"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

// Push notifications: active once google-services.json is added (see
// backend/README.md, "Firebase").
if (file("google-services.json").exists()) {
    apply(plugin = "com.google.gms.google-services")
}
