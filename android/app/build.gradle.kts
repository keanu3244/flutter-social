import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties().apply {
    val keystoreFile = rootProject.file("key.properties")
    if (keystoreFile.exists()) {
        load(FileInputStream(keystoreFile))
    } else {
        logger.warn("key.properties not found; release signing will fail.")
    }
}

configurations.all {
    exclude(group = "com.google.android.play", module = "core")
    exclude(group = "com.google.android.play", module = "core-common")
}

android {
    namespace = "com.yoyocall.klfchtsnig"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.yoyocall.klfchtsnig"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // 自定义 APK 输出文件名
    applicationVariants.all {
        val variant = this
        outputs.all {
            val output = this as com.android.build.gradle.internal.api.BaseVariantOutputImpl
            val abi = output.getFilter(com.android.build.OutputFile.ABI) ?: "universal"
            output.outputFileName = "YoCall_v${variant.versionName}_${variant.versionCode}_${abi}_${variant.buildType.name}.apk"
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String? ?: ""
            keyPassword = keystoreProperties["keyPassword"] as String? ?: ""
            storeFile = file(keystoreProperties["storeFile"] as String? ?: "")
            storePassword = keystoreProperties["storePassword"] as String? ?: ""
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

flutter {
    source = "../.."
}

// 自定义 AAB 输出文件名
tasks.whenTaskAdded {
    if (name.startsWith("bundle") && name.endsWith("Release")) {
        doLast {
            val bundleDir = file("${buildDir}/outputs/bundle/release")
            val aabFile = bundleDir.listFiles()?.find { it.extension == "aab" }
            if (aabFile != null && aabFile.exists()) {
                val versionName = android.defaultConfig.versionName
                val versionCode = android.defaultConfig.versionCode
                val newName = "YoCall_v${versionName}_${versionCode}_release.aab"
                val newFile = File(bundleDir, newName)
                if (aabFile.name != newName) {
                    aabFile.renameTo(newFile)
                    println("AAB renamed to: ${newFile.absolutePath}")
                }
            }
        }
    }
}

dependencies {
    // 使用新的模块化 Play 库替代已废弃的 play:core（兼容 SDK 34+）
    implementation("com.google.android.play:app-update:2.1.0")
    implementation("com.google.android.play:review:2.0.2")
}
