import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_logic.dart';
import '../../i18n/index.dart';

class t54zJOGDfIe extends GetView<tbRcMecDkaRj> {
  const t54zJOGDfIe({super.key});

  @override
  Widget build(BuildContext context) {
    // return CupertinoPageScaffold(
    //   navigationBar: CupertinoNavigationBar(middle: Text('Detail')),
    //   child: Center(
    //     child: Obx(() => Text('Detail args: ${controller.args.value}')),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(title: Text(t04d77UscPe.detailTitle.tr)),
      body: Center(
        child: Obx(
          () => Text(
            t04d77UscPe.detailArgs
                .trParams({'args': controller.args.value.toString()}),
          ),
        ),
      ),
    );
  }
}
