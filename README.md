# Shero

1v1 视频社交 Flutter 应用。

## 技术栈

- **Flutter** 3.10+ / Dart 3.10+
- **GetX** - 状态管理、路由、依赖注入
- **Dio** - 网络请求
- **Drift** - 本地数据库
- **Zego Express** - 音视频通话
- **IAP** - 应用内购买（iOS/Android）

## 主要功能

- 1v1 音视频通话
- IM 即时聊天
- 用户登录/注册
- 用户资料管理
- 金币商店与应用内购买
- 礼物墙与礼物系统
- 首充活动
- 画中画（PIP）
- 多语言支持（中文、英文、阿拉伯语）

## 项目结构

```
lib/
├── bindings/        # GetX 依赖注入
├── constants/       # 常量与枚举
├── core/            # 底层能力（HTTP、日志、主题、工具等）
├── data/            # 数据层（models、local、remote、repository）
├── features/        # 跨页面可复用领域模块
├── gen/             # FlutterGen 生成的资源映射
├── i18n/            # 国际化资源
├── pages/           # 路由级页面
├── routes/          # 路由配置
├── services/        # 应用级单例服务
├── socket_connection/ # 长连接封装
└── widgets/         # 通用组件
```

## 快速开始

### 环境要求

- Flutter SDK ^3.10.0
- Dart SDK ^3.10.0

### 安装依赖

```bash
flutter pub get
```

### 代码生成

```bash
# 一次性生成（资源映射、数据库等）
flutter pub run build_runner build --delete-conflicting-outputs

# 监听模式
flutter pub run build_runner watch --delete-conflicting-outputs
```

### 运行

```bash
# 开发运行
flutter run -d <device>

# 开启完整日志
flutter run --dart-define=DEBUG=true
```

### 构建

```bash
flutter build apk     # Android
flutter build ios     # iOS
```

## 常用命令

| 命令 | 说明 |
|------|------|
| `flutter pub get` | 安装依赖 |
| `flutter analyze` | 代码检查 |
| `dart format lib test` | 格式化代码 |
| `flutter test` | 运行测试 |
| `flutter test --coverage` | 测试覆盖率 |

## 代码规范

- 遵循 Dart 官方风格与 `flutter_lints`
- UI 使用 `flutter_screenutil` 适配（设计稿 375x812）
- 颜色统一使用 `AppColor` 枚举
- 日志统一使用 `appLogger`
- 文案使用 `TranslationKeys` 国际化

## 提交规范

使用 Conventional Commits：

- `feat:` 新功能
- `fix:` Bug 修复
- `docs:` 文档更新
- `refactor:` 代码重构
- `chore:` 构建/工具变更
