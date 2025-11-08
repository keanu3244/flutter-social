import 'dart:collection';

import 'package:flutter/widgets.dart';

/// 全局管理 GetX 控制器的 Tag，便于在需要时获取指定实例的标识。
class ControllerTagManager {
  ControllerTagManager._();

  static final ControllerTagManager _instance = ControllerTagManager._();

  /// 单例访问入口。
  static ControllerTagManager get to => _instance;

  final Map<Type, LinkedHashSet<String>> _tags =
      <Type, LinkedHashSet<String>>{};

  /// 生成唯一 Tag 并注册到指定控制器类型。
  ///
  /// 返回值可直接用于 `Get.put` / `Get.find` 的 [tag] 参数。
  String register<T>() {
    final String tag = UniqueKey().toString();
    _tags.putIfAbsent(T, LinkedHashSet<String>.new).add(tag);
    return tag;
  }

  /// 获取指定控制器类型当前注册的 Tag。
  String? getTag<T>() {
    final LinkedHashSet<String>? tags = _tags[T];
    if (tags == null || tags.isEmpty) {
      return null;
    }
    return tags.last;
  }

  /// 获取指定控制器类型的全部 Tag。
  Iterable<String> getTags<T>() {
    final LinkedHashSet<String>? tags = _tags[T];
    if (tags == null || tags.isEmpty) {
      return const <String>[];
    }
    return List<String>.unmodifiable(tags);
  }

  /// 移除当前注册的 Tag，避免内存泄漏或获取到过期的标识。
  void unregister<T>(String tag) {
    final LinkedHashSet<String>? tags = _tags[T];
    if (tags == null) {
      return;
    }
    tags.remove(tag);
    if (tags.isEmpty) {
      _tags.remove(T);
    }
  }
}
