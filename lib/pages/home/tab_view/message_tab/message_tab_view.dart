import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'message_tab_logic.dart';

class MessageTabView extends StatefulWidget {
  const MessageTabView({super.key});

  @override
  State<MessageTabView> createState() => _MessageTabViewState();
}

class _MessageTabViewState extends State<MessageTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(MessageTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<MessageTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Message')),
      body: const SizedBox.expand(),
    );
  }
}
