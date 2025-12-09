# `encrypt_assets.dart` 使用说明（资源加密工具）

> 本文档说明如何在项目中使用 `tool/encrypt_assets.dart` 对 `assets/` 目录下资源进行压缩与 AES 加密，并自动更新相关配置。

## 一、工具功能概述

- 将项目根目录下 `assets/` 目录里的文件：
  - 递归打包为一个 ZIP 归档；
  - 使用基于域名派生的 AES Key/IV 进行加密；
  - 输出到指定位置（默认 `assets_encrypted/xxx_asset_bundle.enc`）。
- 自动更新：
  - `lib/constants/asset_crypto_config.dart` 中的 `bundleNamePrefix`、`aesKey`、`aesIv`；
  - `pubspec.yaml` 中 `flutter.assets` 配置，添加新的 `.enc` 文件路径，清理错误的 `assets:` 块。

运行完成后，运行时即可通过统一的加密资源包进行解密访问。

## 二、命令行参数说明

脚本入口：`dart run tool/encrypt_assets.dart [参数...]`

支持参数：

- `--domain=<your-domain>`（必填）
  - 用于派生 AES Key 和 IV；
  - 示例：`--domain=mottomeet.com`；
  - 内部会根据域名生成固定长度的 16 字节 Key/IV，禁止直接传入明文 key/iv，避免误用和泄漏。

- `--appName=<your-app-name>`（在未指定 `--output` 时必填）
  - 用于：
    - 决定默认输出文件名：`assets_encrypted/<appName>_asset_bundle.enc`；
    - 更新 `AssetCryptoConfig.bundleNamePrefix`；
  - 会对名称做清洗：只保留字母、数字、`.`、`_`、`-`，其他字符会被替换为 `_`。

- `--input=<assets-dir>`（可选，默认 `assets`）
  - 指定要加密的资源目录；
  - 默认读取仓库根目录下的 `assets/`。

- `--output=<output-path>`（可选）
  - 指定加密后输出文件的完整路径；
  - 若不指定：
    - 必须提供 `--appName`；
    - 默认输出到：`assets_encrypted/<sanitizedAppName>_asset_bundle.enc`。

## 三、前置条件与注意事项

1. 当前工作目录必须是仓库根目录（含 `pubspec.yaml`）：
   - 在项目根执行命令：`dart run tool/encrypt_assets.dart ...`。
2. `lib/constants/asset_crypto_config.dart` 必须存在，且包含 `AssetCryptoConfig` 类以及 `aesKey` / `aesIv` 常量定义：
   - 脚本会尝试更新其中的 `bundleNamePrefix` / `aesKey` / `aesIv`。
3. `pubspec.yaml` 中若有错误位置的 `assets:` 块（例如误写在 `dependencies:` 下），脚本会尝试清理并重新整理到 `flutter:` 下。
4. 会跳过以下文件：
   - 以 `.` 开头的隐藏文件；
   - 已经是 `.enc` 后缀的文件。

## 四、典型使用示例

### 1. 最常用：指定域名和应用名（推荐）

在项目根目录执行：

```bash
dart run tool/encrypt_assets.dart --domain=mottomeet.com --appName=mottomeet
```

行为说明：

- 加密目录：`assets/`；
- 输出文件：`assets_encrypted/mottomeet_asset_bundle.enc`；
- 自动更新：
  - `lib/constants/asset_crypto_config.dart` 中：
    - `bundleNamePrefix = 'mottomeet';`
    - `aesKey` / `aesIv` 为基于 `mottomeet.com` 派生的值；
  - `pubspec.yaml` 中 `flutter.assets` 增加：
    - `- assets_encrypted/mottomeet_asset_bundle.enc`。

### 2. 自定义输入目录和输出路径

例如希望加密 `custom_assets/` 并输出到 `build/encrypted/app.enc`：

```bash
dart run tool/encrypt_assets.dart \
  --domain=mottomeet.com \
  --appName=mottomeet \
  --input=custom_assets \
  --output=build/encrypted/app.enc
```

行为说明：

- 加密目录：`custom_assets/`（归档时前缀仍为 `assets/`，如 `assets/xxx.png`）；
- 输出文件：`build/encrypted/app.enc`；
- `pubspec.yaml` 中会添加：
  - `- build/encrypted/app.enc`。

### 3. 只指定域名与输出路径（不依赖 appName 命名）

若你不希望使用 `appName` 参与默认文件名，可以直接指定 `--output`，此时 `--appName` 仅用于配置：

```bash
dart run tool/encrypt_assets.dart \
  --domain=mottomeet.com \
  --appName=mottomeet \
  --output=assets_encrypted/custom_bundle.enc
```

## 五、运行结果与日志说明

脚本执行过程中会输出：

- 正常完成时：
  - `已将 X 个资源从 assets 加密输出到 ...`；
  - `已更新 lib/constants/asset_crypto_config.dart 中的加密常量`；
  - `已更新 pubspec.yaml 里的 assets 路径`。
- 失败场景：
  - 缺少 `--domain`：提示 `缺少必要参数：--domain=<your-domain>`；
  - 缺少 `--appName` 且未指定 `--output`：提示 `缺少必要参数：--appName=<your-app-name>`；
  - 输入目录不存在：提示 `输入目录不存在: ...`；
  - Key 长度不符合 16/24/32 字节或 IV 长度非 16 字节；
  - 找不到 `asset_crypto_config.dart` 或 `pubspec.yaml` 时抛出错误信息。

根据终端输出提示排查相应问题，一般可快速定位到参数配置或文件路径问题。

## 六、推荐使用习惯与最佳实践

- 将加密脚本集成到构建流程（如 CI/CD）中：
  - 例如在打包前执行一次 `dart run tool/encrypt_assets.dart ...`；
  - 保证线上包始终使用最新加密资源。
- 固定域名与应用名：
  - 保持 `--domain` 与运行时解密逻辑一致；
  - 避免频繁更改导致线上版本与资源不兼容。
- 避免手动编辑 `pubspec.yaml` 中的 `.enc` 相关条目：
  - 统一交给脚本维护，可减少缩进错误和重复配置。

如需扩展脚本功能（例如支持不同加密算法或多环境配置），建议保持命令行参数向后兼容，并在本文档中同步更新说明。

