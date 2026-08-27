plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    // تنظیم نام پکیج مطابق با پروژه شما
    namespace = "com.example.wordpress_app"
    compileSdk = 36 // آپدیت به نسخه ۳۶ برای سازگاری با پکیج‌ها

    // تنظیم نسخه NDK موجود در سیستم شما برای جلوگیری از تلاش برای دانلود
    ndkVersion = "27.0.12077973" 
     
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    defaultConfig {
        applicationId = "com.example.wordpress_app"
        minSdk = flutter.minSdkVersion 
        targetSdk = 36 // آپدیت به نسخه ۳۶
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("debug") {
            isMinifyEnabled = false
            isShrinkResources = false
            signingConfig = signingConfigs.getByName("debug")
        }
        getByName("release") {
            // غیرفعال کردن Minify برای بیلد سریع‌تر و بدون خطای Proguard در حالت تست
            isMinifyEnabled = false
            isShrinkResources = false
            signingConfig = signingConfigs.getByName("debug") // استفاده از امضای دیباگ برای راحتی بیلد
        }
    }

    // بهینه‌سازی برای فایل‌های کتابخانه نیتیو
    aaptOptions {
        @Suppress("DEPRECATION")
        noCompress("so")
    }
}

flutter {
    source = "../.."
}

// غیرفعال کردن تسک‌های NDK برای دور زدن تحریم دانلود NDK
tasks.whenTaskAdded {
    if (name.contains("Ndk") || name.contains("ExternalNativeBuild")) {
        enabled = false
    }
}

// اسکریپت سفارشی برای انتقال خودکار APK به پوشه بیلد اصلی فلاتر پس از اتمام
tasks.whenTaskAdded {
    if (name == "assembleDebug" || name == "assembleRelease") {
        doLast {
            val buildType = if (name.contains("Debug")) "debug" else "release"
            val buildDir = project.layout.buildDirectory.get().asFile
            val srcFile = file("$buildDir/outputs/apk/$buildType/app-$buildType.apk")
            val destDir = file("${rootProject.projectDir}/../build/app/outputs/flutter-apk")
            
            if (srcFile.exists()) {
                destDir.mkdirs()
                val finalName = if (buildType == "debug") "app-debug.apk" else "app-release.apk"
                srcFile.copyTo(file("${destDir}/$finalName"), overwrite = true)
                println(">>> [SUCCESS] APK copied to: ${destDir.absolutePath}/$finalName")
            }
        }
    }
}