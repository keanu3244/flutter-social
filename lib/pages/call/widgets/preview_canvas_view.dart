import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../call_incall_logic.dart';

class PreviewCanvasView extends StatefulWidget {
  final CanvasHost host;
  const PreviewCanvasView({super.key, required this.host});

  @override
  State<PreviewCanvasView> createState() => _PreviewCanvasViewState();
}

class _PreviewCanvasViewState extends State<PreviewCanvasView> {
  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(covariant PreviewCanvasView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.host != widget.host) {
      _attach();
    }
  }

  Future<void> _attach() async {
    final logic = Get.find<CallInCallLogic>();
    await logic.attachPreviewTo(widget.host);
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<CallInCallLogic>();
    return Obx(() {
      logic.previewCanvasTick.value;
      if (widget.host == CanvasHost.full && logic.previewCanvasWidget != null) {
        return logic.previewCanvasWidget!;
      }
      return const SizedBox.shrink();
    });
  }
}
