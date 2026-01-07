plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.phanmemhoctiengtrung"

    compileSdk = 35       // ✔ bắt buộc
    ndkVersion = "27.0.12077973"   // ✔ đúng plugin yêu cầu

    defaultConfig {
        applicationId = "com.example.phanmemhoctiengtrung"

        minSdk = 24       // ✔ FIX QUAN TRỌNG
        targetSdk = 35

        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
