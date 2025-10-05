import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class tWGeVobpBSVc extends GetView<tLeh7ocHjNCV> {
  const tWGeVobpBSVc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tisVcXJ1jBw.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: Text(tisVcXJ1jBw.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(tVRCK5yxjD0.language),
          ),
        ],
      ),
    );
  }
}
