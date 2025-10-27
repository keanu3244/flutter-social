import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';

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
      return ClipOval(
        child: ExtendedImage.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          cache: true,
        ),
      );
    }

    final File file = File(url);
    if (file.existsSync()) {
      return ClipOval(
        child: Image.file(file, width: size, height: size, fit: BoxFit.cover),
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
