import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';
import 'state.dart';

class TestPage extends StatelessWidget {
  const TestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TestLogic logic = Get.put(TestLogic());
    final TestState state = Get.find<TestLogic>().state;

    return Container();
  }
}
