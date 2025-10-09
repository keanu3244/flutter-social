import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class tgCIiFb37N62 extends GetView<tzVu09bPbJMm> {
  const tgCIiFb37N62({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tmECPabagQRf.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: Text(tmECPabagQRf.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(tQay6fbMW8Oib.language),
          ),
        ],
      ),
    );
  }
}
