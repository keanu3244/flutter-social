import 'dart:convert';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

import '../../constants/recharge_from.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/user_models.dart' as um;
import '../../services/user_service.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import 'game_web_arguments.dart';

/// 使用 flutter_inappwebview 打开的游戏 H5 页面
class GameWebViewPage extends StatefulWidget {
  const GameWebViewPage({super.key});

  @override
  State<GameWebViewPage> createState() => _GameWebViewPageState();
}

class _GameWebViewPageState extends State<GameWebViewPage> {
  late final GameWebArguments _args;
  InAppWebViewController? _controller;
  final ValueNotifier<double> _progress = ValueNotifier<double>(0);
  Worker? _walletWorker;
  num? _lastGold;
  static const String _bridgeScript = '''
    (function() {
      if (!window.flutter_inappwebview) return;
      // 桥接旧的 window.Flutter.postMessage
      window.Flutter = {
        postMessage: function(message) {
          try {
            window.flutter_inappwebview.callHandler('Flutter', message);
          } catch (e) {
            console.error('callHandler Flutter failed', e);
          }
        }
      };
      // 兼容 H5 直接调用 JsToNative('event')
      window.JsToNative = function(message) {
        try {
          window.flutter_inappwebview.callHandler('Flutter', message);
        } catch (e) {
          console.error('JsToNative -> callHandler failed', e);
        }
      };
    })();
  ''';

  @override
  void initState() {
    super.initState();
    _args = Get.arguments as GameWebArguments;
    _lastGold = UserService.to.walletInfo?.coinMap?.gold;

    _walletWorker = ever<um.GetUserWalletInfoResponseData?>(
      UserService.to.walletInfoRx,
      (info) async {
        final num? currentGold = info?.coinMap?.gold;
        if (_controller != null &&
            currentGold != null &&
            currentGold != _lastGold) {
          _lastGold = currentGold;
          await _notifyGameRecharge();
        }
      },
    );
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
            Positioned.fill(
              child: InAppWebView(
                initialSettings: InAppWebViewSettings(
                  javaScriptEnabled: true,
                  transparentBackground: false,
                  mediaPlaybackRequiresUserGesture: false,
                  allowsInlineMediaPlayback: true,
                  supportZoom: false,
                  javaScriptCanOpenWindowsAutomatically: true,
                ),
                initialUrlRequest: URLRequest(url: WebUri(_args.url)),
                initialUserScripts: UnmodifiableListView<UserScript>([
                  UserScript(
                    source: _bridgeScript,
                    injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                    forMainFrameOnly: false,
                  ),
                ]),
                onWebViewCreated: (controller) async {
                  _controller = controller;
                  // 兼容旧通道
                  controller.addJavaScriptHandler(
                    handlerName: 'Flutter',
                    callback: (args) =>
                        _handleJsMessage(args.isEmpty ? null : args.first),
                  );
                },
                onLoadStop: (controller, url) async {
                  _progress.value = 1;
                },
                onProgressChanged: (controller, progress) {
                  _progress.value = progress / 100;
                },
                onReceivedError: (controller, request, error) {
                  appLogger.logger.w('游戏 H5 加载错误: ${error.description}');
                },
              ),
            ),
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

  Future<void> _handleJsMessage(dynamic message) async {
    if (message == null) return;
    try {
      dynamic data = message;
      if (message is String) {
        try {
          data = jsonDecode(message);
        } catch (_) {
          data = {'name': message};
        }
      }
      final String? name = data?['name']?.toString();
      final String? event = data?['event']?.toString();
      final String eventName = name ?? event ?? data?.toString() ?? '';
      switch (eventName) {
        case 'newTppClose':
          appLogger.logger.i('game js: newTppClose');
          _closeGame();
          break;
        case 'clickRecharge':
          appLogger.logger.i('game js: clickRecharge');
          _openCoinSheetAndNotify(RechargeFrom.game);
          break;
        case 'recharge':
          appLogger.logger.i('game js: recharge');
          _openCoinSheetAndNotify(RechargeFrom.gameInsufficient);
          break;
        default:
          appLogger.logger.d('game js unknown event: $name');
      }
    } catch (e, s) {
      appLogger.logger.w(
        '解析游戏 js 消息失败: $message',
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> _openCoinSheetAndNotify(RechargeFrom from) async {
    final num? beforeGold = UserService.to.walletInfo?.coinMap?.gold;
    try {
      await CoinStoreBottomSheet.show(from: from);
      // 刷新钱包，保证余额一致
      try {
        await UserService.to.refreshWalletInfo();
      } catch (e, s) {
        appLogger.logger.w(
          '刷新钱包失败（可忽略）: $e',
          error: e,
          stackTrace: s,
        );
      }
      final num? afterGold = UserService.to.walletInfo?.coinMap?.gold;
      if (beforeGold != afterGold) {
        _lastGold = afterGold;
        await _notifyGameRecharge();
      } else {
        appLogger.logger.d('金币无变化，跳过通知游戏');
      }
    } catch (e, s) {
      appLogger.logger.e(
        '打开充值或通知游戏失败',
        error: e,
        stackTrace: s,
      );
    }
  }

  void _closeGame() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back<void>();
    }
  }

  Future<void> _notifyGameRecharge() async {
    final controller = _controller;
    if (controller == null) return;
    await controller.evaluateJavascript(
      source: "javascript:HttpTool.NativeToJs('recharge')",
    );
    appLogger.logger.i('已通知游戏余额更新');
  }
}
