import 'dart:async';

import 'package:event_bus/event_bus.dart';
import 'package:get/get.dart';

/// 全局事件总线服务，集中管理事件发布与订阅
class EventBusService extends GetxService {
  static EventBusService get to => Get.find<EventBusService>();

  final EventBus _eventBus = EventBus();

  /// 暴露原始事件流，便于做高级自定义操作
  EventBus get raw => _eventBus;

  /// 发布事件，事件类型由泛型推导
  void fire<T>(T event) {
    _eventBus.fire(event);
  }

  /// 订阅指定类型的事件流
  Stream<T> on<T>() {
    return _eventBus.on<T>();
  }

  /// 便捷封装订阅，返回订阅句柄以便调用方在生命周期结束时取消
  StreamSubscription<T> listen<T>(
    void Function(T event) onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return on<T>().listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }
}
