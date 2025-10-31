import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'coin_store_logic.dart';

/// 金币商店占位页（UI 已清空）
class CoinStoreView extends GetView<CoinStoreLogic> {
  const CoinStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(TranslationKeys.coinStore.tr)),
      body: const SizedBox.shrink(),
    );
  }
}
