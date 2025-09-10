import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'me_tab_logic.dart';

class MeTabView extends StatefulWidget {
  const MeTabView({super.key});

  @override
  State<MeTabView> createState() => _MeTabViewState();
}

class _MeTabViewState extends State<MeTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(MeTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<MeTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Me')),
      body: const SizedBox.expand(),
    );
  }
}
