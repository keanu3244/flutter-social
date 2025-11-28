# Flutter 核心与插件注册类保留，避免反射被裁剪
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.engine.loader.FlutterLoader { *; }
-keep class io.flutter.plugins.GeneratedPluginRegistrant { *; }

# Play Core 动态特性交互所需类
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.** { *; }

# 如有自定义 Application/Activity 需被外部反射，按包名补充保留规则
-keep class com.example.inke_1v1_demo.** { *; }

# ZEGO Express SDK - 防止混淆导致 MethodChannel 调用失败
-keep class im.zego.** { *; }
-keep class com.zego.** { *; }

# AppsFlyer SDK - 防止混淆导致初始化失败
-keep class com.appsflyer.** { *; }
-dontwarn com.appsflyer.**

# 移除日志调用以减小体积
-assumenosideeffects class android.util.Log {
    public static *** v(...);
    public static *** i(...);
    public static *** w(...);
    public static *** d(...);
    public static *** e(...);
}
