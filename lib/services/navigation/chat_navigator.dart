import '../../data/models/im_models.dart' as im;

/// 聊天导航能力抽象接口
///
/// 用于解除 services 层对 pages 层的直接依赖，
/// 实现类 [ChatNavigatorImpl] 定义在 pages/chat/ 目录下。
abstract class ChatNavigator {
  /// 打开与指定用户的聊天页面
  void openChat({
    num? contactId,
    required int peerUid,
    required String peerName,
    required String peerAvatar,
    required im.IMSendMessageFrom from,
    bool? isOfficial,
  });

  /// 检查是否与指定用户的聊天页面已打开
  bool isChatOpen(int peerUid);
}
