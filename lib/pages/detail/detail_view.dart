import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detail_logic.dart';

class DetailView extends GetView<DetailLogic> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // return CupertinoPageScaffold(
    //   navigationBar: CupertinoNavigationBar(middle: Text('Detail')),
    //   child: Center(
    //     child: Obx(() => Text('Detail args: ${controller.args.value}')),
    //   ),
    // );
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(
        child: Obx(() => Text('Detail args: ${controller.args.value}')),
      ),
    );
  }
}
