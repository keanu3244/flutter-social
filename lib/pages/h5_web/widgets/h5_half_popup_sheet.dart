import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller_tag_manager.dart';
import '../logic.dart';
import '../state.dart';
import 'h5_web_view_container.dart';

class H5HalfPopupSheet extends StatefulWidget {
  const H5HalfPopupSheet({
    super.key,
    required this.initialUrl,
    this.appendOriginalParams = false,
    this.overrideParams,
    this.heightFactor = 0.8,
  });

  final String initialUrl;
  final bool appendOriginalParams;
  final Map<String, String?>? overrideParams;
  final double heightFactor;

  @override
  State<H5HalfPopupSheet> createState() => _H5HalfPopupSheetState();
}

class _H5HalfPopupSheetState extends State<H5HalfPopupSheet> {
  late final String _tag;
  late final H5WebLogic _logic;
  late final H5WebState _state;

  @override
  void initState() {
    super.initState();
    _tag = ControllerTagManager.to.register<H5WebLogic>();
    _logic = Get.put(H5WebLogic(), tag: _tag);
    _state = _logic.state;
    _logic.loadUrl(
      widget.initialUrl,
      appendOriginalParams: widget.appendOriginalParams,
      overrideParams: widget.overrideParams,
    );
  }

  @override
  void dispose() {
    ControllerTagManager.to.unregister<H5WebLogic>(_tag);
    Get.delete<H5WebLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: widget.heightFactor,
      alignment: Alignment.bottomCenter,
      child: Material(
        color: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Obx(() {
          final bool showNavbar = _state.isNativeNavbarEnabled.value;
          final bool isLoading = _state.isLoading.value;
          final double progressValue =
              _state.progress.value.clamp(0, 100) / 100;
          final String title = _state.pageTitle.value.trim();
          final bool shouldShowHeader = showNavbar || title.isNotEmpty;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (shouldShowHeader) _buildHeader(title),
              if (isLoading)
                LinearProgressIndicator(
                  value: progressValue > 0 && progressValue < 1
                      ? progressValue
                      : null,
                  minHeight: 2,
                ),
              Expanded(
                child: H5WebViewContainer(logic: _logic, state: _state),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title.isEmpty ? ' ' : title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}
