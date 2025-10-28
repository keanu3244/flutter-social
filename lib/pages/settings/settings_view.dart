import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import 'settings_logic.dart';

/// 设置页视图
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  void dispose() {
    Get.delete<SettingsLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(TranslationKeys.settings.tr)),
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          SizedBox(height: 8.h),
          ListTile(
            title: Text(TranslationKeys.language.tr),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => AppRoute.language.toNamed(),
          ),
        ],
      ),
    );
  }
}
