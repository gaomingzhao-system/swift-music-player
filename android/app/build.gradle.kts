plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.plugin.compose")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.tempoweather"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.tempoweather"
        // Android 17 only: this project does not support older systems.
        minSdk = 37
        targetSdk = 37
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Glance draws the widget with Compose.
    buildFeatures { compose = true }

    lint {
        // geolocator can post a notification while it tracks the device in the background. This app
        // only ever asks for one position.
        disable += "NotificationPermission"
    }

    buildTypes {
        release {
            // Debug keys keep `flutter run --release` working. Replace them before
            // publishing the app.
            signingConfig = signingConfigs.getByName("debug")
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
    // The version flutter_carplay is compiled against.
    implementation("androidx.car.app:app:1.7.0")
    implementation("androidx.glance:glance-appwidget:1.2.0")

    testImplementation("junit:junit:4.13.2")
    // Android's own classes are empty stubs in a unit test.
    testImplementation("org.json:json:20250517")
}
