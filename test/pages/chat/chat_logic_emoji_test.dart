import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/data/models/im_models.dart' as im;

import 'package:inke_1v1_demo/pages/chat/chat_arguments.dart';
import 'package:inke_1v1_demo/pages/chat/chat_logic.dart';
import 'package:inke_1v1_demo/pages/chat/widgets/chat_emoji_panel.dart';
import 'package:inke_1v1_demo/pages/chat/chat_voice_recorder_controller.dart';
import 'package:inke_1v1_demo/services/im_service.dart';
import 'package:inke_1v1_demo/services/app_config_service.dart';
import 'package:inke_1v1_demo/i18n/translation_service.dart';
import 'package:drift/native.dart';
import 'package:inke_1v1_demo/data/local/database/app_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    Get.testMode = true;
    Get.reset();
    // 注入 ChatLogic 依赖的全局服务，避免 Get.find 报错
    if (!Get.isRegistered<TranslationService>()) {
      Get.put<TranslationService>(TranslationService(), permanent: true);
    }
    // AppConfigService 延迟初始化，不触发网络/存储
    if (!Get.isRegistered<AppConfigService>()) {
      Get.put<AppConfigService>(AppConfigService(), permanent: true);
    }
    // 提供内存数据库，满足 UserProfileRepository 的依赖
    if (!Get.isRegistered<AppDatabase>()) {
      final memoryDb = AppDatabase.forTesting(NativeDatabase.memory());
      Get.put<AppDatabase>(memoryDb, permanent: true);
    }
  });

  group('ChatLogic emoji interactions', () {
    ChatLogic buildLogic() {
      return ChatLogic(
        const ChatArguments(
          contactId: 1,
          peerUid: 2,
          peerName: 'Test',
          peerAvatar: '',
          from: im.IMSendMessageFrom.imChatList,
        ),
        imService: _StubImService(),
        userProvider: const _StubUserProvider(),
        voiceRecorder: _StubVoiceRecorder(),
      );
    }

    test('appendEmoji inserts emoji at caret', () {
      final ChatLogic logic = buildLogic();
      logic.textController.text = 'Hi';
      logic.textController.selection = const TextSelection.collapsed(offset: 2);

      logic.appendEmoji('😀');

      expect(logic.textController.text, 'Hi😀');
      expect(logic.textController.selection.baseOffset, 'Hi😀'.length);
    });

    test('appendEmoji replaces selected text', () {
      final ChatLogic logic = buildLogic();
      logic.textController.text = 'Hello';
      logic.textController.selection = const TextSelection(
        baseOffset: 1,
        extentOffset: 4,
      );

      logic.appendEmoji('😄');

      expect(logic.textController.text, 'H😄o');
      expect(logic.textController.selection.baseOffset, 'H😄'.length);
    });

    test('removeEmoji removes last grapheme when selection collapsed', () {
      final ChatLogic logic = buildLogic();
      logic.textController.text = 'Hi😀';
      logic.textController.selection = TextSelection.collapsed(
        offset: logic.textController.text.length,
      );

      logic.removeEmoji();

      expect(logic.textController.text, 'Hi');
      expect(logic.textController.selection.baseOffset, 'Hi'.length);
    });

    test('removeEmoji removes selected range', () {
      final ChatLogic logic = buildLogic();
      logic.textController.text = 'Test🙂!';
      logic.textController.selection = const TextSelection(
        baseOffset: 4,
        extentOffset: 5,
      );

      logic.removeEmoji();

      expect(logic.textController.text, 'Test!');
      expect(logic.textController.selection.baseOffset, 4);
    });
  });

  group('ChatEmojiPanel', () {
    testWidgets('calls callbacks on emoji and backspace tap', (
      WidgetTester tester,
    ) async {
      String? tappedEmoji;
      bool backspaceTapped = false;
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (BuildContext context, Widget? child) {
            return MaterialApp(
              home: Scaffold(
                body: ChatEmojiPanel(
                  onEmojiSelected: (String emoji) => tappedEmoji = emoji,
                  onBackspace: () => backspaceTapped = true,
                ),
              ),
            );
          },
        ),
      );

      await tester.pumpAndSettle();

      final EmojiPicker picker = tester.widget<EmojiPicker>(
        find.byType(EmojiPicker),
      );
      picker.onEmojiSelected?.call(null, const Emoji('😀', 'grinning-face'));
      expect(tappedEmoji, '😀');

      final ChatEmojiPanel panel = tester.widget<ChatEmojiPanel>(
        find.byType(ChatEmojiPanel),
      );
      panel.onBackspace();
      await tester.pump();
      expect(backspaceTapped, isTrue);
    });
  });
}

class _StubImService extends ImService {
  @override
  Future<void> refreshConversations({int pageSize = 100}) async {}

  @override
  Future<void> refreshTotalUnread() async {}
}

class _StubUserProvider implements ChatUserProvider {
  const _StubUserProvider();

  @override
  int? get uid => 1001;

  @override
  String? get nick => 'Tester';

  @override
  String? get portrait => '';
}

class _StubVoiceRecorder implements ChatVoiceRecorder {
  @override
  Future<void> dispose() async {}

  @override
  Future<bool> ensureReady() async => true;

  @override
  Future<void> start({
    required String filePath,
    VoiceRecorderCallbacks? callbacks,
  }) async {}

  @override
  Future<VoiceRecordingResult?> stop({bool discard = false}) async => null;

  @override
  set onMaxDurationReached(VoidCallback? callback) {}
}
