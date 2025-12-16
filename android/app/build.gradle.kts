plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.vaishnav_bandhan"
    // compileSdk = flutter.compileSdkVersion
    compileSdk = 36
    ndkVersion = flutter.ndkVersion
    signingConfigs {
        create("release") {
            storeFile = file("C:/Users/kaiva/OneDrive/Desktop/keys/keys.jks")
            storePassword = "qwserdxcfgvhbjoiukthytgbfiu65y4t232w3erfg8i87u6ytgre2awserdtfyg"
            keyAlias = "key11"
            keyPassword = "qwserdxcfgvhbjoiukthytgbfiu65y4t232w3erfg8i87u6ytgre2awserdtfyg"
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.busdekho.vaishnavBandhan"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        // targetSdk = flutter.targetSdkVersion
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        } 
        debug { 
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}
dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
    implementation("com.google.android.gms:play-services-ads:24.5.0")
    // implementation("com.google.firebase:firebase-messaging:24.0.0")
    // implementation("com.google.firebase:firebase-analytics")
    // implementation("com.google.android.material:material:1.5.0")
    // implementation("androidx.appcompat:appcompat:1.4.2")
    // coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")

}