import 'package:flutter/foundation.dart';

// 与上游保持一致的常量（如后续需要可扩展）
const kPipDragSpacing = 16.0; // 与窗口边缘的最小留白

@immutable
class _EdgeDragConfig {
  const _EdgeDragConfig({required this.onlyFromEdges, required this.edgePadding});
  final bool onlyFromEdges;
  final double edgePadding;
}
