import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class t0DJbWbhvVTjb extends GetView<tkmWYocU3gH6> {
  const t0DJbWbhvVTjb({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tfuIwebYMTlw.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: Text(tfuIwebYMTlw.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(t7yBzhbD4Xny.language),
          ),
        ],
      ),
    );
  }
}
