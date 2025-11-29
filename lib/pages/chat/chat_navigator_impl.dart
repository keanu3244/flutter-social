import 'package:get/get.dart';

import '../../data/models/im_models.dart' as im;
import '../../routes/app_routes.dart';
import '../../services/navigation/chat_navigator.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';

/// [ChatNavigator] 接口的实现类
///
/// 负责聊天页面的导航和状态查询，在 [InitialBinding] 中注册。
class ChatNavigatorImpl implements ChatNavigator {
  @override
  void openChat({
    num? contactId,
    required int peerUid,
    required String peerName,
    required String peerAvatar,
    required im.IMSendMessageFrom from,
    bool? isOfficial,
  }) {
    final ChatArguments args = ChatArguments(
      contactId: contactId,
      peerUid: peerUid,
      peerName: peerName,
      peerAvatar: peerAvatar,
      from: from,
      isOfficial: isOfficial,
    );
    AppRoute.chat.toNamed(arguments: args, preventDuplicates: false);
  }

  @override
  bool isChatOpen(int peerUid) {
    final String tag = ChatLogic.buildPeerTag(peerUid);
    return Get.isRegistered<ChatLogic>(tag: tag);
  }
}
