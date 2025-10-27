import 'dart:async';

import '../core/http/request/online_status.dart';
import '../data/models/online_status_models.dart' as osm;

/// 在线状态仓储，负责按固定间隔轮询后端接口。
class OnlineStatusRepository {
  const OnlineStatusRepository();

  /// 监听单个用户的在线状态，默认 30s 刷新一次。
  Stream<osm.OnlineStatusData?> watchSingle(
    int uid, {
    Duration interval = const Duration(seconds: 30),
  }) {
    final controller = StreamController<osm.OnlineStatusData?>();

    Timer? timer;

    Future<void> fetch() async {
      try {
        final value = await _fetchStatus(uid);
        if (!controller.isClosed) {
          controller.add(value);
        }
      } catch (error, stackTrace) {
        if (!controller.isClosed) {
          controller.addError(error, stackTrace);
        }
      }
    }

    controller
      ..onListen = () {
        fetch();
        timer = Timer.periodic(interval, (_) => fetch());
      }
      ..onCancel = () {
        timer?.cancel();
        timer = null;
        if (!controller.isClosed) {
          controller.close();
        }
      };

    return controller.stream;
  }

  Future<osm.OnlineStatusData?> _fetchStatus(int uid) async {
    final List<osm.OnlineStatusData> list = await OnlineStatusRequest.getStatus(
      uids: [uid],
    );
    if (list.isEmpty) return null;
    return list.firstWhere(
      (element) => element.uid == uid,
      orElse: () => list.first,
    );
  }
}
