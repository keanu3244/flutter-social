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
    } else if (args is Map<dynamic, dynamic>) {
      parsed = ChatArguments.fromMap(args);
    } else {
      throw ArgumentError(
        'Chat route requires ChatArguments or Map payload. Received: ${args.runtimeType}',
      );
    }

    final String tag = parsed.contactId.toString();
    if (!Get.isRegistered<ChatLogic>(tag: tag)) {
      Get.put<ChatLogic>(ChatLogic(parsed), tag: tag);
    }
  }
}
