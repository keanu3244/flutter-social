import 'dart:io';

import 'package:flutter/material.dart';

import '../../../widgets/app_image.dart';

/// 聊天场景专用头像组件，支持网络、本地文件与占位图。
class ChatAvatar extends StatelessWidget {
  const ChatAvatar({super.key, required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return _placeholder();
    }

    if (url.startsWith('http')) {
      return AppImage.network(
        url: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        shape: AppImageShape.circle,
      );
    }

    final File file = File(url);
    if (file.existsSync()) {
      return AppImage.file(
        file: file,
        width: size,
        height: size,
        fit: BoxFit.cover,
        shape: AppImageShape.circle,
      );
    }

    return _placeholder();
  }

  Widget _placeholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade200,
      ),
      alignment: Alignment.center,
      child: Icon(Icons.person, color: Colors.grey, size: size / 2),
    );
  }
}
