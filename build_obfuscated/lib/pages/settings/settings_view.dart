import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class t6GC4lb7DVHx extends GetView<tkQDXlc8CqO6> {
  const t6GC4lb7DVHx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t04d77UscPe.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          const SizedBox(height: 8),
          ListTile(
            title: Text(t04d77UscPe.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(tSCXRu63Vob.language),
          ),
        ],
      ),
    );
  }
}
