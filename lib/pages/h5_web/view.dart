import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import 'controller_tag_manager.dart';
import 'logic.dart';
import 'state.dart';
import 'widgets/h5_web_view_container.dart';

class H5WebPage extends StatefulWidget {
  const H5WebPage({super.key});

  @override
  State<H5WebPage> createState() => _H5WebPageState();
}

class _H5WebPageState extends State<H5WebPage> {
  late final String _tag;
  late H5WebLogic logic;
  late H5WebState state;
  late final VideoPlayerController _videoController;
  Worker? _loadingWorker;

  @override
  void initState() {
    super.initState();
    _tag = ControllerTagManager.to.register<H5WebLogic>();
    logic = Get.put(H5WebLogic(), tag: _tag);
    state = Get.find<H5WebLogic>(tag: _tag).state;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool showNavbar = state.isNativeNavbarEnabled.value;
      final String title = state.pageTitle.value;
      final bool isLoading = state.isLoading.value;
      final bool shouldPlayLoadingVideo = state.shouldPlayLoadingVideo.value;
      final int? showBarPreference = state.showBarPreference.value;
      // 优先尊重 H5 显式传入的展示开关，其次沿用逻辑层记录的原生导航栏状态
      final bool hasExplicitShowBar = showBarPreference != null;
      final bool showBarFromPreference = showBarPreference == 1;
      final bool shouldDisplayAppBar = hasExplicitShowBar
          ? showBarFromPreference
          : (showNavbar || title.isNotEmpty);

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: shouldDisplayAppBar
            ? AppBar(
                backgroundColor: Colors.white,
                title: Text(
                  title.isEmpty ? ' ' : title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            : null,
        body: Stack(
          children: [
            Positioned.fill(child: _buildWebView()),
            if (isLoading && shouldPlayLoadingVideo)
              _buildLoadingOverlay(context),
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    _loadingWorker?.dispose();
    _videoController.dispose();
    ControllerTagManager.to.unregister<H5WebLogic>(_tag);
    Get.delete<H5WebLogic>(tag: _tag);
    super.dispose();
  }

  Widget _buildWebView() {
    return H5WebViewContainer(logic: logic, state: state);
  }

  Widget _buildLoadingOverlay(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black,
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
