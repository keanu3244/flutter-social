import 'dart:async';

import 'package:get/get.dart';

import '../../data/models/gift_models.dart';
import 'gift_wall_controller.dart';

/// 礼物墙协调器，封装控制器的创建与查找逻辑，方便不同页面复用。
class GiftWallCoordinator {
  GiftWallCoordinator._();

  /// 获取指定 tag 的礼物墙控制器，不存在时按需创建。
  static GiftWallController ensureController({
    required String tag,
    required GiftFromType fromType,
  }) {
    if (!Get.isRegistered<GiftWallController>(tag: tag)) {
      Get.lazyPut<GiftWallController>(
        () => GiftWallController(fromType: fromType),
        tag: tag,
        fenix: true,
      );
    }
    final GiftWallController controller = Get.find<GiftWallController>(
      tag: tag,
    );
    if (controller.fromType != fromType) {
      // 如果同一个 tag 对应的来源类型不同，强制刷新保持一致。
      unawaited(controller.load(force: true));
    } else {
      unawaited(controller.ensureLoaded());
    }
    return controller;
  }

  /// 主动释放指定 tag 的控制器。
  static void dispose(String tag) {
    if (Get.isRegistered<GiftWallController>(tag: tag)) {
      Get.delete<GiftWallController>(tag: tag);
    }
  }
}
