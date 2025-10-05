import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class teePzzb8JH8R extends GetView<t8usekcYvaeB> {
  const teePzzb8JH8R({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t6OiTSG7jKr.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: Text(t6OiTSG7jKr.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(twwNknGA4Pt.language),
          ),
        ],
      ),
    );
  }
}
