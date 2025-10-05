# H5 页面

这是一个简化的 H5 页面，使用 `flutter_inappwebview` 来显示网页内容。

## 功能特性

- **固定 URL**: 页面加载固定的 URL（当前设置为 `https://www.baidu.com`）
- **自动播放**: 支持音视频自动播放，无需用户交互
- **权限管理**: 自动请求并处理摄像头、麦克风、存储权限
- **基本控制**: 提供刷新按钮
- **加载进度**: 显示页面加载进度条

## 文件结构

- `h5_b_view.dart`: 视图文件，包含 UI 布局
- `h5_b_logic.dart`: 控制器文件，包含业务逻辑
- `h5_b_binding.dart`: 依赖绑定文件

## 权限配置

### Android
已在 `android/app/src/main/AndroidManifest.xml` 中配置：
- `CAMERA`: 摄像头权限
- `RECORD_AUDIO`: 录音权限
- `WRITE_EXTERNAL_STORAGE`: 存储权限
- `READ_EXTERNAL_STORAGE`: 存储权限

### iOS
已在 `ios/Runner/Info.plist` 中配置：
- `NSCameraUsageDescription`: 摄像头使用说明
- `NSMicrophoneUsageDescription`: 麦克风使用说明
- `NSPhotoLibraryUsageDescription`: 相册使用说明

## 使用方法

1. 在路由中注册页面：
```dart
GetPage(
  name: AppRoutes.h5B,
  page: () => const H5BView(),
  binding: H5BBinding(),
)
```

2. 导航到页面：
```dart
Get.toNamed(AppRoutes.h5B);
```

## 自定义 URL

如需修改固定 URL，请在 `h5_b_logic.dart` 中修改 `fixedUrl` 变量：

```dart
final String fixedUrl = 'https://your-website.com';
```

## 注意事项

- 确保目标网站支持 HTTPS
- 某些网站可能需要额外的权限配置
- 建议在真机上测试权限功能
