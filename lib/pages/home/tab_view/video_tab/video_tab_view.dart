import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'video_tab_logic.dart';

class VideoTabView extends StatefulWidget {
  const VideoTabView({super.key});

  @override
  State<VideoTabView> createState() => _VideoTabViewState();
}

class _VideoTabViewState extends State<VideoTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(VideoTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<VideoTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Video')),
      body: const SizedBox.expand(),
    );
  }
}
