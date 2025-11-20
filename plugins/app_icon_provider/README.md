# app_icon_provider

本地插件：获取当前应用图标的 PNG 字节，用于 About Us 等场景展示。

## 使用

```dart
import 'package:app_icon_provider/app_icon_provider.dart';

final bytes = await AppIconProvider.getAppIconBytes();
```

返回 `Uint8List?`，取不到时为 null。
***
