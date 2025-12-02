import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../i18n/index.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'widgets/conversation_list_view.dart';

/// 消息 Tab 页面
///
/// 页面只负责布局框架（背景、AppBar），
/// 会话列表的展示与业务逻辑完全由 [ConversationListView] 组件处理。
class MessageTabView extends StatelessWidget {
  const MessageTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);

    return Stack(
      children: [
        // 底色
        Container(color: Colors.white),
        // 顶部背景图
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
            centerTitle: false,
            title: Text(TranslationKeys.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: const ConversationListView(),
        ),
      ],
    );
  }
}
