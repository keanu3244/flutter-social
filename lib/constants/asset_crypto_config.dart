/// 资源加密相关配置：运行时仅读取常量，具体值由脚本生成。
class AssetCryptoConfig {
  AssetCryptoConfig._();

  /// AES-128 密钥与 IV（由脚本写入，长度固定为 16 字节）。
  static const String aesKey = 'useyocall.com_ke';
  static const String aesIv = 'useyocall.com_iv';

  /// 输出加密包的应用名前缀（由脚本自动更新）。
  static const String bundleNamePrefix = 'yocall';

  /// 打包后的加密资源包路径：`assets_encrypted/<appName>_asset_bundle.enc`
  static const String encryptedBundleAsset =
      'assets_encrypted/${bundleNamePrefix}_asset_bundle.enc';
}
