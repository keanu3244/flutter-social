import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:r_forbidshot/forbidshot_widget.dart';

import '../logic.dart';
import '../state.dart';

class H5WebViewContainer extends StatelessWidget {
  const H5WebViewContainer({
    super.key,
    required this.logic,
    required this.state,
  });

  final H5WebLogic logic;
  final H5WebState state;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final String? initialUrl = state.initialUrl.value;
      if (initialUrl == null) {
        return const SizedBox.shrink();
      }

      return ForbidshotWidget(
        onScreenShot: () {
          logic.bridgeManager?.sendEvent(action: 'screenshot');
        },
        captureWidget: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: Container(
            color: Colors.black,
            alignment: Alignment.center,
          ),
        ),
        child: InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(initialUrl)),
          initialSettings: logic.webViewSettings,
          onWebViewCreated: logic.onWebViewCreated,
          onLoadStart: logic.onLoadStart,
          onLoadStop: logic.onLoadStop,
          onProgressChanged: logic.onProgressChanged,
          onUpdateVisitedHistory: logic.onUpdateVisitedHistory,
          shouldOverrideUrlLoading: logic.shouldOverrideUrlLoading,
          initialUserScripts: logic.initialUserScripts,
          onPermissionRequest: (controller, request) async {
            bool grantAll = true;
            for (final resource in request.resources) {
              final granted = await _ensureResourcePermission(resource);
              if (!granted) {
                grantAll = false;
                break;
              }
            }

            return PermissionResponse(
              resources: request.resources,
              action: grantAll
                  ? PermissionResponseAction.GRANT
                  : PermissionResponseAction.DENY,
            );
          },
        ),
      );
    });
  }
}

Future<bool> _ensureResourcePermission(PermissionResourceType resource) async {
  final permission = _permissionFromResource(resource);
  if (permission == null) {
    return false;
  }

  PermissionStatus status = await permission.status;
  if (status.isGranted || status.isLimited) {
    return true;
  }

  if (status.isPermanentlyDenied) {
    return false;
  }

  status = await permission.request();
  return status.isGranted || status.isLimited;
}

Permission? _permissionFromResource(PermissionResourceType resource) {
  final resourceName = resource.toString();
  if (resourceName.contains('CAMERA') || resourceName.contains('VIDEO')) {
    return Permission.camera;
  }
  if (resourceName.contains('MICROPHONE') || resourceName.contains('AUDIO')) {
    return Permission.microphone;
  }
  return null;
}
