---
alwaysApply: true
---


### 技术栈与版本
- **Dart/Flutter**: Dart >= 3.8.1, Flutter >= 3.29.0（以 `pubspec.lock` 为准）
- **主要依赖（直连）**:
  - **状态路由/依赖**: `get` / `get_storage`
  - **网络**: `dio`
  - **日志**: `logger`
  - **适配/UI**: `flutter_screenutil`, `extended_image`, `extended_tabs`, `pull_to_refresh`, `flutter_smart_dialog`, `svgaplayer_flutter_rhr`
  - **媒体**: `video_player`, `image_picker`, `just_audio`, `flutter_sound`, `audio_session`, `wakelock_plus`
  - **平台/权限**: `permission_handler`, `device_info_plus`, `package_info_plus`, `path_provider`, `flutter_udid`, `app_tracking_transparency`
  - **实时音视频**: `zego_express_engine`
  - **链接/协议**: `url_launcher`
  - **加密**: `encrypt`

### 运行与基础命令
- **开发**: `flutter run -d <device>`
- **iOS**: `flutter build ios --release`（如需真机，使用 Xcode 配置签名）
- **Android**: `flutter build apk --release`
- **依赖升级**: `flutter pub upgrade --major-versions`

### 代码结构与框架约定（GetX）
- **路由**: 使用 `GetMaterialApp` 与 `GetPage`，统一在 `routes.dart` 维护；禁止混用多套路由框架。
- **依赖注入**: 使用 `Get.put`/`Get.lazyPut`/`Get.find`；避免全局单例滥用。
- **状态管理**: 优先 `GetxController` + `Obx`；避免在 `build` 中发起副作用。
- **导航**: 使用 `Get.to`/`Get.offAll` 等，统一封装导航工具层，便于埋点与错误处理。

### 目录结构与命名（统一）
- 总览（仅列关键目录）：
  - `lib/pages/{name}/`
    - `{name}_view.dart`（视图，`GetView<{Name}Logic>`）
    - `{name}_logic.dart`（控制器，`GetxController`）
    - `{name}_binding.dart`（依赖绑定，`Bindings`）
    - `widgets/`（可选：局部子组件，页面内私有）
  - `lib/routes/`
    - `app_routes.dart`（路由常量）
    - `app_pages.dart`（集中注册 `GetPage`）
    - `middlewares/`（如 `auth_middleware.dart`，实现 `GetMiddleware`）
  - `lib/services/`（全局服务：鉴权/音频/Socket/配置/存储等；通过 Get 依赖注入）
  - `lib/widgets/`（全局通用组件：按钮/空态/骨架屏/播放器控件等；无副作用）
  - `lib/core/`
    - `http/`（`http_client.dart`、`interceptors/`：鉴权/重试/日志）
    - `error/`（业务异常/错误模型/统一映射）
    - `utils/`（通用工具与 `extension`，无副作用）
    - `logger/`（日志封装）
  - `lib/data/`
    - `models/`（不可变优先，`fromJson/toJson`）
    - `providers/remote`（网络数据源；UI 禁止直连）
    - `providers/local`（本地数据源：`get_storage`/文件/DB）
    - `repositories/`（聚合多数据源，暴露业务友好接口）
  - `lib/constants/`（`api_endpoints.dart`、`storage_keys.dart`、`app_constants.dart`）
  - `lib/theme/`（`app_theme.dart`、`colors.dart`、`text_styles.dart`、`dimens.dart`）
  - `lib/i18n/`（国际化相关：`translation_keys.dart`、`app_translations.dart`、`translation_service.dart`、`en_us.dart`、`zh_cn.dart`、`index.dart`）
  - `lib/bindings/initial_binding.dart`（应用级依赖注入，配置于 `GetMaterialApp.initialBinding`）
  - `assets/`（images/icons/animations/audio/video；`snake_case` 命名，并在 `pubspec.yaml` 声明）
  - `test/`（优先覆盖 `logic` 与 `services/repositories` 的核心业务逻辑）
- 命名规范：
  - 目录与文件使用 `snake_case`；类名使用 `PascalCase`
  - 控制器：`{Name}Logic`（文件：`{name}_logic.dart`）
  - 视图：`{Name}View`（文件：`{name}_view.dart`）
  - 绑定：`{Name}Binding`（文件：`{name}_binding.dart`）
  - 路由常量：集中 `AppRoutes`（`routes/app_routes.dart`）
- 路由注册示例：
  ```dart
  GetPage(
    name: AppRoutes.home,
    page: () => const HomeView(),
    binding: HomeBinding(),
    transition: Transition.cupertino,
  )
  ```
- 视图/逻辑/绑定约定：
  - View 通过 `GetView<Logic>` 获取 `controller`，用 `Obx` 监听 `Rx` 状态
  - Logic 使用 `Rx` 管理状态；`onInit` 读参与订阅，`onReady` 首帧后拉取数据，`onClose` 释放资源
  - Binding 使用 `Get.lazyPut(() => Logic())` 注入；页面级默认不 `permanent`
- 导航约定：
  - `Get.toNamed(AppRoutes.detail, arguments: {...})`
  - `Get.back(result: ...)`
  - `Get.offAllNamed(AppRoutes.home)`
  - 如需统一埋点/降级，封装导航工具再调用上述 API



### UI 适配与组件
- 在应用入口初始化 `ScreenUtil`，统一使用 `.w/.h/.sp` 做尺寸与字体适配；禁止写死像素值。
  ```dart
  ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    builder: (_, __) => GetMaterialApp(...),
  );
  ```
- 图片优先使用 `extended_image`（缓存/占位/裁切）；长列表配合缓存避免 OOM。
- 刷新统一使用 `pull_to_refresh`，封装下拉/上拉控件，处理空/错误态与分页参数。
- 弹窗统一 `flutter_smart_dialog`，集中配置遮罩、交互节流。
- SVGA 动画使用 `svgaplayer_flutter_rhr`，提前缓存，避免主线程抖动。

### 网络层（Dio）
- 统一创建单例 `Dio`，配置：超时、`baseUrl`、`User-Agent`、`Accept`、`Content-Type: application/json`、重试策略、请求/响应日志（在 Debug 环境）。
- 拦截器职责：
  - 鉴权头注入（如 `Authorization`/Token）
  - 统一错误码与异常转换（网络/超时/取消）
  - 业务态码统一处理（如 401 触发登录态清理与路由跳转）
- 提供取消请求与并发去重；大文件下载/上传使用 `onReceiveProgress`/`onSendProgress`。

### 本地存储
- 轻量键值存储使用 `get_storage`，提供统一 key 常量与读写封装。
- 文件读写路径通过 `path_provider` 获取（`temporaryDirectory`/`applicationDocumentsDirectory`）。

### 日志规范
- 封装 `logger`，按级别输出（v/d/i/w/e），生产环境关闭敏感内容；
- 错误链路打印 `stackTrace`，网络层打印 `requestId`。

### 权限与隐私
- 权限请求统一通过 `permission_handler`，按需请求，前置文案说明与兜底入口（设置页）。
- iOS 需在 `Info.plist` 配置：
  - `NSCameraUsageDescription`
  - `NSMicrophoneUsageDescription`
  - `NSPhotoLibraryUsageDescription`
  - `NSPhotoLibraryAddUsageDescription`
  - `NSUserTrackingUsageDescription`（配合 `app_tracking_transparency`）
- Android 在 `AndroidManifest.xml` 添加对应权限，并处理分区存储/前台服务（如录音、摄像、网络）。
- ATT（iOS14+）：仅在需要个性化/归因前弹出请求，并提供功能降级路径。

### 多媒体（音频/录音/视频）
- 音频焦点与会话：使用 `audio_session` 统一配置类别/模式（播放/录音/通话），处理来电/切后台中断与恢复。
- 播放：使用 `just_audio`，封装播放器，支持缓存、预加载、耳机线控、播放队列（如需）。
- 录音：使用 `flutter_sound`，在录音前申请麦克风权限，保存至 `path_provider` 路径，统一格式与编码参数。
- 视频：使用 `video_player`，网络视频需处理缓冲与重试，页面 `dispose` 时释放控制器；全屏播放管理方向与亮度。
- 常亮：播放/通话期间通过 `wakelock_plus.enable()` 保持屏幕常亮，结束后关闭。

### 实时音视频（ZEGO Express 3.21.0）
- 初始化：以 `AppID`/`AppSign` 或基于服务端返回的 Token 初始化；
- 权限：进入房间前确保已获取相机/麦克风权限；
- 房间与流：封装加入/退出房间、推/拉流、静音、摄像头切换等接口，处理弱网重连；
- 资源释放：页面退出或断网时及时 `logout`/`uninit`，防止资源泄露；
- 设备管理：监听设备变化（耳机插拔/蓝牙），动态切换音频路由；
- 日志：开启 SDK 日志并与业务日志打通，便于问题排查。

### 即时信令（socket_io_client）
- 连接管理：封装自动重连、心跳与超时；
- 事件模型：统一事件常量与数据模型，所有监听在 `onInit` 订阅、`onClose` 取消订阅；
- 线程与生命周期：前后台切换时暂停/恢复非关键订阅，避免内存泄漏。

### 应用内购买（IAP）
- 使用 `in_app_purchase`：
  - 启动时查询可售商品与已有购买；
  - 发起购买后以服务端校验回执为准更新权益；
  - 处理中断/失败/重复购买情形；
  - 沙箱与生产环境可切换，注意 iOS/Android 差异；
- iOS 需在 App Store Connect 配置商品，Android 在 Play Console 配置并做好签名与测试账户。

### URL/跳转
- 统一使用 `url_launcher`，先 `canLaunchUrl` 再 `launchUrl`；外链/拨号/邮件等按平台差异处理。

### 加密与安全
- `encrypt` 用于对称/非对称加密；密钥与盐值不得明文写入仓库，需从安全端点或本地安全区获取；
- 对敏感日志脱敏；避免在客户端做强业务安全校验（改在服务端）。

### 平台差异与构建
- Android 使用 Flutter 推荐的 `compileSdk/minSdk/targetSdk`；如因三方库需要更高 `minSdk`，统一评估后再调高；
- iOS：开启所需后台模式（如音频/VoIP 视需求），`Info.plist`/签名/Capabilities 与依赖保持一致；
- 产物命名与版本号遵循 `pubspec.yaml` 的 `version`（`build-number` 递增）。

### 错误处理与体验
- 关键链路（登录/支付/通话/录音/上传）必须有明确的 UI 态与重试；
- 全局错误页与空态组件统一；
- 网络波动与权限被拒场景，给出可操作的引导与降级方案。

### 国际化（i18n）
- **框架选择**: 使用 GetX 内置的国际化支持，配置在 `GetMaterialApp` 中。
- **目录结构**:
  - `lib/i18n/translation_keys.dart`：集中管理所有翻译 key 的常量类
  - `lib/i18n/app_translations.dart`：继承 `Translations` 的主配置类
  - `lib/i18n/translation_service.dart`：翻译服务类，提供语言切换等功能
  - `lib/i18n/en_us.dart`：英文翻译文件
  - `lib/i18n/zh_cn.dart`：中文翻译文件
  - `lib/i18n/index.dart`：统一导出文件
- **服务注入**: `TranslationService` 作为全局服务，在 `InitialBinding` 中注入：
  ```dart
  class InitialBinding extends Bindings {
    @override
    void dependencies() {
      Get.put<TranslationService>(TranslationService(), permanent: true);
    }
  }
  ```
- **配置规范**:
  ```dart
  GetMaterialApp(
    translations: AppTranslations(),
    locale: Get.deviceLocale,
    fallbackLocale: const Locale('en', 'US'),
    initialBinding: InitialBinding(),
    // ... 其他配置
  );
  ```
- **使用规范**:
  - 所有翻译 key 必须定义在 `TranslationKeys` 类中作为常量
  - 多语言文件中的 key 也使用常量，避免拼写错误：`TranslationKeys.httpConnectTimeout: '连接超时'`
  - UI 中使用：`TranslationKeys.loginButton.tr` 或直接 `'login_button'.tr`
  - 服务调用：`TranslationService.to.changeLocale('zh', 'CN')`
  - 重点处理网络请求错误的国际化，在 `ExceptionHandler` 中使用翻译
- **语言支持**:
  - 默认支持中文（zh_CN）和英文（en_US）
  - 系统语言优先，不支持时回退到英文
  - 可通过 `TranslationService` 动态切换语言
- **维护原则**:
  - 新增翻译先在 `TranslationKeys` 中定义常量
  - 同步更新所有语言文件
  - 网络请求相关错误必须国际化
  - 避免在代码中硬编码文本

### 代码风格与质量
- 遵循 `flutter_lints`（已在 `analysis_options.yaml` 启用）；
- 命名语义化、函数短小、避免深层嵌套；
- 封装可复用组件与服务层；
- 重要公共 API/类写文档注释，单测优先覆盖业务核心逻辑。

### 最佳实践片段
- Dio 单例（示意）：
  ```dart
  class HttpClient {
    static final HttpClient _instance = HttpClient._();
    factory HttpClient() => _instance;
    late final Dio dio;
    HttpClient._() {
      dio = Dio(BaseOptions(
        baseUrl: const String.fromEnvironment('BASE_URL', defaultValue: ''),
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
      ));
      dio.interceptors.addAll([
        // add(AuthInterceptor()),
        // add(RetryInterceptor()),
        // add(LogInterceptor(requestBody: true, responseBody: true)),
      ]);
    }
  }
  ```
- 音频会话（示意）：
  ```dart
  final session = await AudioSession.instance;
  await session.configure(const AudioSessionConfiguration(
    avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
    avAudioSessionCategoryOptions: {AVAudioSessionCategoryOptions.allowBluetooth, AVAudioSessionCategoryOptions.defaultToSpeaker},
    androidAudioAttributes: AndroidAudioAttributes(
      contentType: AndroidAudioContentType.speech,
      usage: AndroidAudioUsage.voiceCommunication,
    ),
  ));
  ```

### 禁止/避免
- 直接在 UI 层发起网络/权限/播放器等重逻辑；
- 在 `dispose` 遗漏控制器与流的关闭；
- 在未申请权限就访问相机/麦克风/相册；
- 将密钥/Token/服务端地址硬编码进仓库；
- 在代码中硬编码用户可见的文本，必须使用国际化。

