import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_logic.dart';
import '../../i18n/index.dart';

class tStA81YA5yb extends GetView<tao8ZZbKFnD6> {
  const tStA81YA5yb({super.key});

  @override
  Widget build(BuildContext context) {
    // return CupertinoPageScaffold(
    //   navigationBar: CupertinoNavigationBar(middle: Text('Detail')),
    //   child: Center(
    //     child: Obx(() => Text('Detail args: ${controller.args.value}')),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(title: Text(tisVcXJ1jBw.detailTitle.tr)),
      body: Center(
        child: Obx(
          () => Text(
            tisVcXJ1jBw.detailArgs
                .trParams({'args': controller.args.value.toString()}),
          ),
        ),
      ),
    );
  }
}
