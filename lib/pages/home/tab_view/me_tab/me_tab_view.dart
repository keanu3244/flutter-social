import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'me_tab_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';

class MeTabView extends StatefulWidget {
  const MeTabView({super.key});

  @override
  State<MeTabView> createState() => _MeTabViewState();
}

class _MeTabViewState extends State<MeTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(MeTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<MeTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 顶部背景图在 HomeView 外层统一处理
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);
    return Stack(
      children: [
        // 底色（可按需更换）
        Container(color: Colors.white),
        // 顶部背景图（在 Scaffold 外层，位于状态栏下方，覆盖到 AppBar 区域后面）
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SizedBox(
            width: double.infinity,
            height: headerHeight,
            child: Assets.images.headBg.image(
              fit: BoxFit.cover,
              width: double.infinity,
              height: headerHeight,
            ),
          ),
        ),
        // 前景内容
        Scaffold(
          appBar: AppBar(
            title: const Text('Me'),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
          ),
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: EdgeInsets.zero,
            children: const [
              SizedBox(height: 12),
              ListTile(title: Text('个人中心占位'), subtitle: Text('这里展示个人资料、设置等内容')),
            ],
          ),
        ),
      ],
    );
  }
}
