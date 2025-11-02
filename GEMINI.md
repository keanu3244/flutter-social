# GEMINI 代码伴侣报告

## 项目概览

这是一个名为“Inke 1v1 Demo”的 Flutter 1对1视频聊天应用程序项目。该应用程序使用 Flutter 框架构建，并利用 GetX 生态系统进行状态管理、路由和依赖注入。它似乎是一个功能丰富的应用程序，具有聊天、视频通话、用户资料和应用内购买等功能。该应用程序设计为多语言，支持英语、中文和阿拉伯语。

**关键技术和库：**

*   **框架：** Flutter
*   **状态管理和路由：** GetX
*   **UI：**
    *   `flutter_screenutil` 用于响应式 UI
    *   `easy_refresh` 用于下拉刷新和无限滚动
    *   `flutter_smart_dialog` 用于自定义对话框
    *   `svga_player_flutter_rhr` 用于 SVGA 动画
    *   `emoji_picker_flutter` 用于表情符号选择
*   **通信：**
    *   `zego_express_engine` 用于实时音频/视频
    *   `dio` 用于 HTTP 请求
*   **本地存储：** `get_storage`
*   **音频：** `flutter_sound`、`just_audio`
*   **应用内购买：** `in_app_purchase`
*   **其他：** `permission_handler`、`device_info_plus`、`image_picker`、`url_launcher` 等。

**架构：**

该项目遵循基于功能的架构，职责分离清晰。它使用 GetX Bindings 来管理每个功能/屏幕的依赖项。路由集中在 `app_pages.dart` 和 `app_routes.dart` 中。该应用程序还包括国际化 (i18n) 支持。

## 构建和运行

**先决条件：**

*   已安装 Flutter SDK
*   已安装 Dart SDK
*   安装了 Flutter 插件的相应 IDE（如 VS Code 或 Android Studio）。

**关键命令：**

*   **获取依赖项：**
    ```bash
    flutter pub get
    ```
*   **运行代码生成：**
    ```bash
    flutter pub run build_runner build
    ```
*   **运行应用程序：**
    ```bash
    flutter run
    ```
*   **构建发布版应用程序：**
    ```bash
    flutter build <platform>
    ```
    （例如，`flutter build apk`、`flutter build ios`）

## 开发约定

*   **状态管理：** 项目使用 GetX 进行状态管理。控制器用于管理每个屏幕的状态。
*   **路由：** GetX 用于路由。路由在 `lib/routes/app_pages.dart` 和 `lib/routes/app_routes.dart` 中定义。
*   **依赖注入：** GetX Bindings 用于依赖注入。每个功能都有自己的绑定文件。
*   **本地化：** 应用程序使用 `get` 包进行国际化。翻译键在 `lib/i18n/translation_keys.dart` 中定义，翻译在 `lib/i18n/en.dart`、`lib/i18n/zh.dart` 和 `lib/i18n/ar.dart` 中。
*   **代码生成：** `flutter_gen_runner` 用于生成资产代码，可在 `lib/gen/` 中找到。
*   **样式：** 自定义主题在 `lib/core/theme/app_theme.dart` 中定义。`flutter_screenutil` 用于响应式设计。