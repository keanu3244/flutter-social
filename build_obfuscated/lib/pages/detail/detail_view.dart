import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_logic.dart';
import '../../i18n/index.dart';

class tghIcZ1brqW extends GetView<tS3jdYb6yCyV> {
  const tghIcZ1brqW({super.key});

  @override
  Widget build(BuildContext context) {
    // return CupertinoPageScaffold(
    //   navigationBar: CupertinoNavigationBar(middle: Text('Detail')),
    //   child: Center(
    //     child: Obx(() => Text('Detail args: ${controller.args.value}')),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(title: Text(t6OiTSG7jKr.detailTitle.tr)),
      body: Center(
        child: Obx(
          () => Text(
            t6OiTSG7jKr.detailArgs
                .trParams({'args': controller.args.value.toString()}),
          ),
        ),
      ),
    );
  }
}
