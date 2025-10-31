# 仓库规范

## 项目结构与模块组织
- `lib/`：应用代码
  - `pages/<feature>/`：页面（GetX 三件套）：`<feature>_view.dart`、`<feature>_logic.dart`、`<feature>_binding.dart`
  - `routes/`：`app_routes.dart`（路由常量）、`app_pages.dart`（GetPage 注册）
  - `core/`：HTTP 客户端、拦截器、工具方法、日志
  - `services/`：应用级服务（如用户、Socket）
  - `i18n/`、`constants/`、`bindings/`、`widgets/`
- `test/`：Dart/Flutter 测试（`*_test.dart`），路径镜像 `lib/`
- 平台目录：`android/`、`ios/`、`macos/`、`windows/`、`linux/`、`web/`

## 构建、测试与开发命令
- 安装依赖：`flutter pub get`
- 代码检查：`flutter analyze`（使用 `analysis_options.yaml` 与 `flutter_lints`）
- 格式化：`dart format .`
- 单元/组件测试：`flutter test`（覆盖率：`flutter test --coverage`）
- 运行应用：`flutter run -d <device>`（如 `-d chrome`、`-d ios`、`-d android`）
- 发布构建：`flutter build apk | ios | macos | web`
- HTTP/日志配置：使用 dart-defines
  - `--dart-define=BASE_URL=https://api.example.com`
  - `--dart-define=DEBUG=false`

## 代码风格与命名约定
- 遵循 Dart 风格，2 空格缩进；遵循 `flutter_lints`
- 文件：`snake_case.dart`；类：`UpperCamelCase`；方法/变量：`lowerCamelCase`
- 页面遵循 GetX 三件套命名：`home_view.dart`、`home_logic.dart`、`home_binding.dart`
- 避免使用 `print`；统一使用 `appLogger` 与 HTTP 拦截器输出日志
- 组件尽量小而精；优先使用 `const` 构造函数
- 使用中文注释
- 布局间距：使用 `Column`/`Row` 时，如需设置子项之间的间距，优先使用 `spacing` 属性进行统一控制；如不可用再考虑 `Padding`/`SizedBox` 等方式保持风格一致。
- 响应式尺寸：项目统一使用 `flutter_screenutil`。除非确实需要保持 1:1 的绝对高度比例，组件的高度、间距与圆角等尺寸应优先使用 `.w`，避免在不同分辨率设备上出现高度不一致。

## 国际化（i18n）规范
- 所有显示在界面上的文本必须支持国际化，禁止在代码中写死字符串（无论中文、英文或其他语言）。
- 新增任何静态文本时，必须在 `i18n/` 下的翻译资源中同步新增对应的键值并提供必要语言的翻译。
- 代码中仅使用翻译键进行引用，不直接书写字面量字符串；按项目现有的 i18n 实现方式调用翻译（如 `tr('key')`、`S.of(context).key`、GetX 的 `.tr` 等，以当前项目实际为准）。
- 文案覆盖范围包括但不限于：标题、按钮、占位符、提示/错误信息、Toast/Dialog 文案、空态与加载文案。
- 键命名以英文的小驼峰来定义，方便复用。
- 新增多语言可以检查是否已经存在相同的翻译资源，如果已经存在可以直接使用已有的翻译资源。
- 新增多语言优先在末尾追加键值。

## 测试规范
- 测试放在 `test/` 下，并镜像 `lib/` 目录结构
- 测试文件命名为 `*_test.dart`；使用 `group()` 进行逻辑分组
- 本地执行 `flutter test` 并确保通过后再提交 PR
- 优先覆盖核心工具（如加解密）、服务、路由逻辑

## 提交与 PR 规范
- 使用 Conventional Commits：`feat:`、`fix:`、`docs:`、`refactor:`、`chore:`
  - 示例：`feat: add H5 page with inappwebview and routing`
- PR 必须包含：
  - 清晰描述与关联 Issue（如 `Closes #123`）
  - UI 变更需附截图/GIF
  - 测试说明与配置变更（`dart-define`、系统权限）

## 安全与配置提示
- 禁止提交敏感信息。将各类 ID/密钥（如 Zego `appID`、`appSign`）通过 `--dart-define` 或安全存储注入
- 网络配置通过 `BASE_URL` 读取（见 `core/http/http_client.dart`）
- 各平台权限在 `AndroidManifest.xml` 与 `Info.plist` 中配置；访问相机/麦克风/存储需相应更新

## 新增页面（GetX）
1) 创建 `lib/pages/<feature>/{<feature>_view, <feature>_logic, <feature>_binding}.dart`
2) 在 `routes/app_routes.dart` 中新增路由常量
3) 在 `routes/app_pages.dart` 中通过 `GetPage` 注册页面
4) 使用 `Get.toNamed(AppRoutes.<feature>)` 导航

## 组件型 Widget（GetX）规范
- 适用范围：非路由页面、组件式 UI（例如 Home 的 Tab 内容区），不单独作为路由存在。
- 目录组织：放在所属页面目录下，按功能模块分组。例如（Home Tabs）：
  - `lib/pages/home/tab_view/video_tab/video_tab_view.dart`
  - `lib/pages/home/tab_view/video_tab/video_tab_logic.dart`
  - `lib/pages/home/tab_view/message_tab/message_tab_view.dart`
  - `lib/pages/home/tab_view/message_tab/message_tab_logic.dart`
  - `lib/pages/home/tab_view/me_tab/me_tab_view.dart`
  - `lib/pages/home/tab_view/me_tab/me_tab_logic.dart`
- GetX 生命周期管理：
  - 组件使用 StatefulWidget，自主管理其 GetX Controller 生命周期。
  - 在 `initState` 中：`Get.put(<Feature>Logic(), tag: _tag)`，其中 `_tag = UniqueKey().toString()`。
  - 在 `dispose` 中：`Get.delete<<Feature>Logic>(tag: _tag)`。
  - 组件 Controller 不应注册到全局 Binding，保持组件内聚与可复用。
- Tab 内容缓存：
  - 需要在 Tab 切换间保持状态时，用 `KeepAliveWrapper`（见 `lib/widgets/keep_alive_wrapper.dart`）包裹组件。
  - 在父级 `TabBarView` 中的推荐写法：`KeepAliveWrapper(child: <Feature>TabView())`。
- Tab 容器（以 Home 为例）：
  - 使用 `DefaultTabController` + `TabBarView(physics: NeverScrollableScrollPhysics())` 禁止左右滑动。
  - 通过底部 `BottomNavigationBar` 控制切换，调用 `DefaultTabController.of(context).animateTo(index)`。
- Tab 索引状态存放在所属页面的 GetX Logic 中（如 `HomeLogic.selectedTabIndex`）。

说明：路由级页面维持既有三件套结构，放置于 `lib/pages/<feature>/`，并在 `routes/app_pages.dart` 中集中注册。

## GetX 状态管理约定
- 控制器中的响应式字段需按职责拆分为细粒度 `Rx`（例如 `Rxn<UserInfo>`、`RxList<UserAlbum>`、`Rx<ProfileLoadingStatus>` 等），避免大型聚合对象统一 `.obs`，以便未来扩展与局部刷新。
- 仅当业务需要一致性快照时，才额外引入派生只读 view model，并保持其生成逻辑集中于控制器内部。
- 路由参数统一封装为专用数据类（如 `UserProfileArguments`），绑定层负责解构并以 `uid` 作为唯一 tag 注册逻辑，页面通过 `logic.args` 或 `logic.state` 读取。

## 路由参数规范
- 所有路由跳转若需传递参数，必须定义类型明确的数据模型（如 `XXXArguments`），禁止直接使用 `Map` / `dynamic` 传参。
- 页面绑定层负责校验并注入该数据模型，Logic 仅接受强类型参数，确保编译期可发现字段变更。
- 旧有 Map 传参场景在迭代时需补充数据模型并迁移完成后移除兼容代码。

## 静态资源与映射（FlutterGen）
- 目录与注册：统一存放于 `assets/`（图片默认放在 `assets/images/`）。已在 `pubspec.yaml` 的 `flutter.assets` 中注册：`- assets/`、`- assets/images/`。
- 生成映射：使用 `build_runner` + `flutter_gen_runner` 自动生成资源映射到 `lib/gen/assets.gen.dart`。
  - 安装/更新依赖：`flutter pub get`
  - 一次生成：`flutter pub run build_runner build --delete-conflicting-outputs`
  - 监听生成：`flutter pub run build_runner watch --delete-conflicting-outputs`
- 引用规则：严禁在代码中手写字符串路径（如 `Image.asset('assets/images/xxx.png')`）。必须通过生成的映射访问。
  - 导入：`import 'package:inke_1v1_demo/gen/assets.gen.dart';`
  - 图片（Widget）：`Assets.images.xxx.image(width: 24, height: 24)`
  - 图片（路径）：`Assets.images.xxx.path`
- 命名规范：文件名使用小写下划线（snake_case），示例：`user_avatar.png`、`tab_home_selected.png`。
- 新增资源：将文件放入 `assets/images/`（或新增子目录如 `assets/icons/`）。如新增顶级目录，请在 `pubspec.yaml` 中登记后，执行代码生成。
- 可选集成：如需使用 SVG/Lottie，请在依赖中自行引入相应包（例如 `flutter_svg`、`lottie`），然后通过映射文件调用对应扩展 API。

## 对话
- 使用中文对话
