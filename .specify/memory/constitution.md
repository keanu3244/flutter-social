<!--
Sync Impact Report
Version change: N/A → 1.0.0
Modified principles: 新增（I–V）
Added sections: Core Principles, Operational Constraints, Development Workflow, Governance
Removed sections: 无
Templates requiring updates (✅ updated / ⚠ pending):
- ✅ .specify/templates/plan-template.md（已补充 Flutter 目录结构与宪章检查项）
- ✅ .specify/templates/spec-template.md（复核后无需改动）
- ✅ .specify/templates/tasks-template.md（已替换示例路径与流程以符合宪章）
- ✅ （暂无命令模板文件需同步）
Follow-up TODOs: 无
-->
# INKE 1v1 Demo Constitution

## Core Principles

### I. 分层架构与模块边界
我们必须保持 Flutter 代码按照“核心能力 → 业务领域 → UI”三层结构组织，所有模块按约定目录落位。
- `lib/core/` 只承载底层能力（HTTP、日志、主题、存储、工具等），`lib/data/` 实现模型、数据源与仓储，`lib/features/`/`lib/pages/` 分别复用领域模块与路由级页面。
- `bindings/initial_binding.dart` 负责注册所有全局服务且需要 `permanent: true`，页面级 Binding 只能绑定自身依赖。
- `constants/`、`routes/`、`services/`、`socket_connection/`、`widgets/` 等目录必须保持各自职责，禁止跨目录耦合或散落定义。
- 生成文件（如 `lib/gen/assets.gen.dart`、`lib/data/local/database/app_database.g.dart`）只能通过 `flutter pub run build_runner build --delete-conflicting-outputs` 生成，严禁手动修改。
原因：清晰的模块边界确保代码可维护、可复用，并避免跨层耦合造成的隐性回归。

### II. UI 风格与组件一致性
所有 UI 实现必须遵循统一的样式与组件约束，保持跨端一致体验。
- 布局优先使用组件自带的 `spacing`/`gap` 参数，确需补充时才使用 `Padding`/`SizedBox`，并尽可能使用 `const` 组件与无状态构建。
- 尺寸统一通过 `flutter_screenutil` 的 `.w`、`.sp` 等扩展获取，除特定按屏幕高适配的场景外不得直接使用裸 `double`。
- 全局颜色由 `AppColor` 提供，页面或组件私有颜色优先使用 `Theme.of(context)`；禁止写死十六进制色值。
- 所有图片与字体必须经 `pubspec.yaml` 声明并通过 `Assets` 访问，禁止手写路径。
- `StreamSubscription`、`AnimationController`、`TextEditingController` 等状态对象必须在 `dispose`/`onClose` 中释放，避免内存泄漏。
原因：一致的 UI 规则降低多端适配成本，确保视觉、交互与性能满足上线要求。

### III. 全量国际化与文案治理
所有显示文案必须纳入国际化体系，保证多语言同步。
- 文案键统一在 `lib/i18n/translation_keys.dart` 维护，键名全大写、常量使用 `lowerCamelCase`，页面引用 `.tr` 或 `TranslationKeys.xxx.tr`。
- 新增文案时，必须同步更新 `en.dart`、`zh.dart`、`ar.dart` 等语言文件；新增语言需同步 `app_translations.dart` 与 `MyApp.supportedLocales`。
- 三方组件（如 EasyRefresh）追加文案时需接入同一翻译源，保持占位符格式（如 `@uid`、`@text`）。
原因：统一的翻译治理链路避免遗漏导致的文案回归，并支持快速扩展新语言市场。

### IV. 数据、网络与服务约束
数据获取、持久化与服务初始化必须复用既定基础设施，保持行为可预测。
- 网络请求只能通过 `lib/core/http/http_client.dart` 发起，接口定义放在 `lib/core/http/request/`，统一使用 `getDataOrThrow`、`postDataOrThrow` 等方法处理业务错误。
- 仓储层 `lib/data/repository/` 负责聚合远端与本地数据源，禁止在 UI 层直接访问数据库或本地文件。
- Drift 表结构仅能在 `app_database.dart` 定义，`AppDatabase.generateLocalMessageId()` 负责生成本地消息 ID；本地缓存统一用 `StorageService` + `StorageKey`。
- 长连与加密能力需复用 `lib/socket_connection/`，事件分发必须通过 `EventBusService`，禁止直接操作底层 `event_bus`。
- 全局服务在 `InitialBinding` 中注册并触发初始化逻辑（如 `AppConfigService.init()`、`GoodsService.bootstrap()`），日志统一使用 `appLogger`。
原因：复用统一的数据与服务抽象提升可靠性，确保鉴权、重试与缓存策略保持一致。

### V. 质量保障与自动化
交付过程必须通过工具链保障质量，确保上线稳定可回溯。
- 依赖管理使用 `flutter pub get`，代码提交前必须执行 `dart format lib test` 与 `flutter analyze`，并根据需求运行 `flutter test` 或 `flutter test --coverage`。
- 涉及资源或数据库结构变更时必须运行 `flutter pub run build_runner build --delete-conflicting-outputs` 或对应 watch 命令同步生成文件。
- 收集日志与排查问题时统一通过 `appLogger`，生产包默认警告级别，调试全量日志需通过 `--dart-define=DEBUG=true` 启动。
- 禁止使用 `print`、随意新增全局枚举或偏离既定目录结构；提交信息必须遵循 Conventional Commits（如 `feat: ...`、`fix: ...`）。
原因：严格的工具链与日志策略让问题可定位、可复现，避免上线缺陷与配置漂移。

## Operational Constraints
- 静态资源放置在 `assets/images/`、`assets/fonts/` 等目录，命名使用 `snake_case`，并在 `pubspec.yaml` 中登记后再生成 `lib/gen/assets.gen.dart`。
- 敏感配置与域名统一从 `AppConstants` 与 `AgwEnvironmentOptions` 获取，禁止提交真实密钥，必要时通过 `--dart-define` 注入。
- 业务域名必须复用 `AppConstants.apiUrl`/`h5Url`，新增域名需经过评审并统一配置。
- 相机、麦克风、存储等权限改动需要同步更新 `android/AndroidManifest.xml` 与 `ios/Runner/Info.plist`，保持与业务实现一致。
- 新增长连逻辑优先复用 `SocketService`，避免重复实现加密或错误码映射。

## Development Workflow
1. 启动开发前执行 `flutter pub get` 并根据需要开启 `flutter pub run build_runner watch --delete-conflicting-outputs`。
2. 设计路由时使用 `AppRoute` 枚举与扩展方法，页面 Binding 校验并注入强类型 `*Arguments`。
3. 实现页面逻辑时拆分细粒度 `Rx`，使用 `Obx` 包裹最小 UI 单元，并确保控制器生命周期可追踪。
4. 提交前完成格式化、静态检查与必要测试，提交流程遵循 Conventional Commits；如需并行开发，保持 feature 分支清晰。
5. 调试使用 `flutter run -d <device>`（如 `ios`、`android`、`chrome`），生产发布通过 `flutter build apk|ios|macos|web` 并记录构建参数。

## Governance
- 本宪章是项目治理的唯一来源；所有 `/speckit` 命令在执行前必须通过“Constitution Check”确认遵守五项核心原则与运营约束。
- 修订宪章需提交变更说明与影响分析，同步更新相关模板（plan/spec/tasks 等）并在合并前经项目维护者确认；重大架构变更需附迁移方案。
- 版本号遵循语义化：移除或重写原则时提升 MAJOR；新增或显著扩展内容时提升 MINOR；文字澄清或排版调整使用 PATCH。
- 审核流程要求在 PR 检查清单中验证宪章合规性，若发现违规，需在合并前整改并记录处理结果。

**Version**: 1.0.0 | **Ratified**: 2025-11-05 | **Last Amended**: 2025-11-05
