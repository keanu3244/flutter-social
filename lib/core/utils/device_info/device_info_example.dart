import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

/// 设备信息使用示例
class DeviceInfoExample {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final DeviceInfo deviceInfo = await DeviceInfoUtils.getAllDeviceInfo();
      debugPrint('完整设备信息: $deviceInfo');
      debugPrint('设备型号: ${deviceInfo.deviceModel}');
      debugPrint('系统版本: ${deviceInfo.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${deviceInfo.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String deviceId = await DeviceInfoUtils.getDeviceId();
    debugPrint('设备ID: $deviceId');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final AppInfo appInfo = await DeviceInfoUtils.getAppInfo();
      debugPrint('应用名称: ${appInfo.appName}');
      debugPrint('包名: ${appInfo.packageName}');
      debugPrint('版本: ${appInfo.fullVersion}');
      debugPrint('构建签名: ${appInfo.buildSignature}');
      if (appInfo.installerStore != null) {
        debugPrint('安装来源: ${appInfo.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final AndroidDeviceInfo? androidInfo =
          await DeviceInfoUtils.getAndroidDeviceInfo();
      if (androidInfo != null) {
        debugPrint('Android设备信息: $androidInfo');
        debugPrint('设备型号: ${androidInfo.deviceModel}');
        debugPrint('制造商: ${androidInfo.manufacturer}');
        debugPrint('系统版本: ${androidInfo.fullSystemVersion}');
        debugPrint('SDK版本: ${androidInfo.sdkInt}');
        debugPrint('是否真机: ${androidInfo.isPhysicalDevice}');
      } else {
        debugPrint('当前不是Android设备');
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final IOSDeviceInfo? iosInfo = await DeviceInfoUtils.getIOSDeviceInfo();
      if (iosInfo != null) {
        debugPrint('iOS设备信息: $iosInfo');
        debugPrint('设备名称: ${iosInfo.name}');
        debugPrint('设备型号: ${iosInfo.model}');
        debugPrint('系统版本: ${iosInfo.fullSystemVersion}');
        debugPrint('本地化型号: ${iosInfo.localizedModel}');
        debugPrint('是否真机: ${iosInfo.isPhysicalDevice}');
        debugPrint('机器类型: ${iosInfo.utsname.machine}');
      } else {
        debugPrint('当前不是iOS设备');
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class DeviceInfoWidget extends StatefulWidget {
  const DeviceInfoWidget({super.key});

  @override
  State<DeviceInfoWidget> createState() => _DeviceInfoWidgetState();
}

class _DeviceInfoWidgetState extends State<DeviceInfoWidget> {
  DeviceInfo? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  Future<void> _loadDeviceInfo() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final info = await DeviceInfoUtils.getAllDeviceInfo();
      setState(() {
        deviceInfo = info;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设备信息')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('获取设备信息失败: $error'),
                  ElevatedButton(
                    onPressed: _loadDeviceInfo,
                    child: const Text('重试'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('基本信息'),
                  _buildInfoItem('平台', deviceInfo!.platform),
                  _buildInfoItem('设备ID', deviceInfo!.udid),
                  _buildInfoItem('设备型号', deviceInfo!.deviceModel),
                  _buildInfoItem(
                    '系统版本',
                    deviceInfo!.iosInfo?.systemVersion ?? '',
                  ),
                  _buildInfoItem(
                    '是否真机',
                    deviceInfo!.isPhysicalDevice ? '是' : '否',
                  ),

                  const SizedBox(height: 20),
                  _buildSectionTitle('应用信息'),
                  _buildInfoItem('应用名称', deviceInfo!.appInfo.appName),
                  _buildInfoItem('包名', deviceInfo!.appInfo.packageName),
                  _buildInfoItem('版本', deviceInfo!.appInfo.fullVersion),
                  _buildInfoItem('构建签名', deviceInfo!.appInfo.buildSignature),
                  if (deviceInfo!.appInfo.installerStore != null)
                    _buildInfoItem('安装来源', deviceInfo!.appInfo.installerStore!),

                  if (deviceInfo!.androidInfo != null) ...[
                    const SizedBox(height: 20),
                    _buildSectionTitle('Android设备详情'),
                    _buildInfoItem('品牌', deviceInfo!.androidInfo!.brand),
                    _buildInfoItem(
                      '制造商',
                      deviceInfo!.androidInfo!.manufacturer,
                    ),
                    _buildInfoItem('产品', deviceInfo!.androidInfo!.product),
                    _buildInfoItem('硬件', deviceInfo!.androidInfo!.hardware),
                    _buildInfoItem(
                      'SDK版本',
                      deviceInfo!.androidInfo!.sdkInt.toString(),
                    ),
                    _buildInfoItem(
                      'Android ID',
                      deviceInfo!.androidInfo!.androidId,
                    ),
                  ],

                  if (deviceInfo!.iosInfo != null) ...[
                    const SizedBox(height: 20),
                    _buildSectionTitle('iOS设备详情'),
                    _buildInfoItem('设备名称', deviceInfo!.iosInfo!.name),
                    _buildInfoItem(
                      '本地化型号',
                      deviceInfo!.iosInfo!.localizedModel,
                    ),
                    _buildInfoItem(
                      '机器类型',
                      deviceInfo!.iosInfo!.utsname.machine,
                    ),
                    if (deviceInfo!.iosInfo!.identifierForVendor != null)
                      _buildInfoItem(
                        '供应商标识',
                        deviceInfo!.iosInfo!.identifierForVendor!,
                      ),
                  ],

                  const SizedBox(height: 20),
                  _buildSectionTitle('其他信息'),
                  _buildInfoItem(
                    '获取时间',
                    '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, '0')}-${deviceInfo!.timestamp.day.toString().padLeft(2, '0')} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, '0')}:${deviceInfo!.timestamp.minute.toString().padLeft(2, '0')}:${deviceInfo!.timestamp.second.toString().padLeft(2, '0')}',
                  ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadDeviceInfo,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class DeviceInfoCollector {
  static Future<DeviceInfo?> collectDeviceInfo() async {
    try {
      final deviceInfo = await DeviceInfoUtils.getAllDeviceInfo();

      debugPrint('设备信息收集完成:');
      debugPrint('- 设备ID: ${deviceInfo.udid}');
      debugPrint('- 设备型号: ${deviceInfo.deviceModel}');
      debugPrint('- 系统版本: ${deviceInfo.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${deviceInfo.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${deviceInfo.isPhysicalDevice}');

      return deviceInfo;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(DeviceInfo deviceInfo) {
    final payload = {
      'device_id': deviceInfo.udid,
      'platform': deviceInfo.platform,
      'device_model': deviceInfo.deviceModel,
      'system_version': deviceInfo.iosInfo?.systemVersion,
      'is_physical_device': deviceInfo.isPhysicalDevice,
      'app_name': deviceInfo.appInfo.appName,
      'app_version': deviceInfo.appInfo.fullVersion,
      'package_name': deviceInfo.appInfo.packageName,
      'timestamp': deviceInfo.timestamp.millisecondsSinceEpoch,
    };

    if (deviceInfo.androidInfo != null) {
      payload.addAll({
        'android_brand': deviceInfo.androidInfo!.brand,
        'android_manufacturer': deviceInfo.androidInfo!.manufacturer,
        'android_sdk_int': deviceInfo.androidInfo!.sdkInt,
        'android_id': deviceInfo.androidInfo!.androidId,
      });
    }

    if (deviceInfo.iosInfo != null) {
      final iosPayload = {
        'ios_name': deviceInfo.iosInfo!.name,
        'ios_machine': deviceInfo.iosInfo!.utsname.machine,
      };

      if (deviceInfo.iosInfo!.identifierForVendor != null) {
        iosPayload['ios_vendor_id'] = deviceInfo.iosInfo!.identifierForVendor!;
      }

      payload.addAll(iosPayload);
    }

    return payload;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(DeviceInfo deviceInfo) async {
    try {
      final payload = buildDevicePayload(deviceInfo);
      debugPrint('准备发送设备信息: $payload');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
