import 'package:get/get.dart';

import '../../controller/gift_controller.dart';
import '../../data/models/gift_models.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    final dynamic args = Get.arguments;
    late final ChatArguments parsed;
    if (args is ChatArguments) {
      parsed = args;
    } else {
      throw ArgumentError(
        'Chat route requires ChatArguments. Received: ${args.runtimeType}',
      );
    }

    final String tag = ChatLogic.buildTag(parsed);
    Get.put<GiftController>(
      GiftController(fromType: GiftFromType.im),
      tag: tag,
    );
    Get.put<ChatLogic>(ChatLogic(parsed), tag: tag);
  }
}
