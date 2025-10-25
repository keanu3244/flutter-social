import 'package:get/get.dart';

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

    final String tag = parsed.contactId.toString();
    if (!Get.isRegistered<ChatLogic>(tag: tag)) {
      Get.put<ChatLogic>(ChatLogic(parsed), tag: tag);
    }
  }
}
