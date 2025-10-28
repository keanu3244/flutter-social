import 'package:get/get.dart';

import '../../data/models/gift_models.dart';
import '../../features/gift_wall/gift_wall_coordinator.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    final dynamic rawArgs = Get.arguments;
    if (rawArgs is! ChatArguments) {
      throw ArgumentError(
        'Chat route requires ChatArguments. Received: ${rawArgs.runtimeType}',
      );
    }
    final ChatArguments args = rawArgs;
    final String tag = ChatLogic.buildTag(args);

    if (!Get.isRegistered<ChatLogic>(tag: tag)) {
      Get.lazyPut<ChatLogic>(
        () => ChatLogic(args),
        tag: tag,
        fenix: true,
      );
    }

    GiftWallCoordinator.ensureController(
      tag: tag,
      fromType: GiftFromType.im,
    );
  }
}
