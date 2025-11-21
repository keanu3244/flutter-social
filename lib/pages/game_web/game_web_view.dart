import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/logger/app_logger.dart';
import '../../services/user_service.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import '../../constants/recharge_from.dart';
import '../../data/models/user_models.dart' as um;
import 'game_web_arguments.dart';

/// 使用 webview_flutter 打开的游戏 H5 页面
class GameWebViewPage extends StatefulWidget {
  const GameWebViewPage({super.key});

  @override
  State<GameWebViewPage> createState() => _GameWebViewPageState();
}

class _GameWebViewPageState extends State<GameWebViewPage> {
  late final GameWebArguments _args;
  late final WebViewController _controller;
  final ValueNotifier<double> _progress = ValueNotifier<double>(0);
  Worker? _walletWorker;
  num? _lastGold;

  @override
  void initState() {
    super.initState();
    _args = Get.arguments as GameWebArguments;
    _lastGold = UserService.to.walletInfo?.coinMap?.gold;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (v) => _progress.value = v / 100,
          onPageFinished: (_) => _progress.value = 1,
          onWebResourceError: (error) {
            appLogger.w('游戏 H5 加载错误: ${error.description}');
          },
        ),
      )
      ..addJavaScriptChannel(
        'Flutter',
        onMessageReceived: (JavaScriptMessage message) {
          try {
            final dynamic data = jsonDecode(message.message);
            final name = data['name'];
            switch (name) {
              case 'newTppClose':
                //用户在游戏大厅点击关闭按钮
                appLogger.i('game js: newTppClose');
                _closeGame();
                break;
              case 'clickRecharge':
                // 用户主动点击增加金币按钮回调
                appLogger.i('game js: clickRecharge');
                _openCoinSheetAndNotify(RechargeFrom.game);
                break;
              case 'recharge':
                // 用户下注时，余额不足回调
                appLogger.i('game js: recharge');
                _openCoinSheetAndNotify(RechargeFrom.gameInsufficient);
                break;
              default:
                appLogger.d('game js unknown event: $name');
            }
          } catch (e, s) {
            appLogger.w('解析游戏 js 消息失败: ${message.message}', e, s);
          }
        },
      )
      ..loadRequest(Uri.parse(_args.url));

    _walletWorker = ever<um.GetUserWalletInfoResponseData?>(
      UserService.to.walletInfoRx,
      (info) async {
        final num? currentGold = info?.coinMap?.gold;
        if (currentGold != null && currentGold != _lastGold) {
          _lastGold = currentGold;
          await _notifyGameRecharge();
        }
      },
    );
  }

  Future<void> _openCoinSheetAndNotify(RechargeFrom from) async {
    final num? beforeGold = UserService.to.walletInfo?.coinMap?.gold;
    try {
      await CoinStoreBottomSheet.show(from: from);
      // 刷新钱包，保证余额一致
      try {
        await UserService.to.refreshWalletInfo();
      } catch (e, s) {
        appLogger.w('刷新钱包失败（可忽略）: $e', e, s);
      }
      final num? afterGold = UserService.to.walletInfo?.coinMap?.gold;
      if (beforeGold != afterGold) {
        _lastGold = afterGold;
        await _notifyGameRecharge();
      } else {
        appLogger.d('金币无变化，跳过通知游戏');
      }
    } catch (e, s) {
      appLogger.e('打开充值或通知游戏失败', e, s);
    }
  }

  void _closeGame() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back<void>();
    }
  }

  Future<void> _notifyGameRecharge() async {
    await _controller.runJavaScript(
      "javascript:HttpTool.NativeToJs('recharge')",
    );
    appLogger.i('已通知游戏余额更新');
  }

  @override
  void dispose() {
    _progress.dispose();
    _walletWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        removeLeft: true,
        removeRight: true,
        child: Stack(
          children: [
            Positioned.fill(child: WebViewWidget(controller: _controller)),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ValueListenableBuilder<double>(
                valueListenable: _progress,
                builder: (context, value, _) {
                  if (value >= 1) return const SizedBox.shrink();
                  return LinearProgressIndicator(
                    value: value,
                    backgroundColor: Colors.black12,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
