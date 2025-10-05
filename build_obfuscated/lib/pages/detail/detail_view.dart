import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_logic.dart';
import '../../i18n/index.dart';

class tseja6NwSDQ extends GetView<tGIXAzbC4Kc6> {
  const tseja6NwSDQ({super.key});

  @override
  Widget build(BuildContext context) {
    // return CupertinoPageScaffold(
    //   navigationBar: CupertinoNavigationBar(middle: Text('Detail')),
    //   child: Center(
    //     child: Obx(() => Text('Detail args: ${controller.args.value}')),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(title: Text(tfuIwebYMTlw.detailTitle.tr)),
      body: Center(
        child: Obx(
          () => Text(
            tfuIwebYMTlw.detailArgs
                .trParams({'args': controller.args.value.toString()}),
          ),
        ),
      ),
    );
  }
}
