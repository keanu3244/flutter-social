import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'h5_b_logic.dart';

class H5BView extends GetView<H5BLogic> {
  const H5BView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 加载进度条
          Obx(() {
            if (controller.isLoading.value) {
              return LinearProgressIndicator(
                value: controller.progress.value / 100,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
              );
            }
            return const SizedBox.shrink();
          }),
          // WebView 容器
          Expanded(
            child: InAppWebView(
              initialUrlRequest: URLRequest(url: WebUri(controller.initialUrl)),
              initialSettings: controller.webViewSettings,
              onWebViewCreated: controller.onWebViewCreated,
              onLoadStart: controller.onLoadStart,
              onLoadStop: controller.onLoadStop,
              onProgressChanged: controller.onProgressChanged,
              onPermissionRequest: (controller, request) async {
                // 自动允许摄像头和麦克风权限
                if (request.resources.contains(PermissionResourceType.CAMERA) ||
                    request.resources.contains(
                      PermissionResourceType.MICROPHONE,
                    )) {
                  return PermissionResponse(
                    resources: request.resources,
                    action: PermissionResponseAction.GRANT,
                  );
                }
                return PermissionResponse(
                  resources: request.resources,
                  action: PermissionResponseAction.DENY,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
