import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'message_tab_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';

class MessageTabView extends StatefulWidget {
  const MessageTabView({super.key});

  @override
  State<MessageTabView> createState() => _MessageTabViewState();
}

class _MessageTabViewState extends State<MessageTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(MessageTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<MessageTabLogic>(tag: _tag);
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
            title: const Text('Message'),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
          ),
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: EdgeInsets.zero,
            children: const [
              SizedBox(height: 12),
              ListTile(title: Text('消息功能占位'), subtitle: Text('这里展示消息列表/会话等内容')),
            ],
          ),
        ),
      ],
    );
  }
}
