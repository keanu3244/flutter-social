import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../core/http/request/album.dart' as album_req;
import '../../core/http/request/user.dart' as user_req;
import '../../data/local/database/app_database.dart';
import '../../data/local/database/user_profile_local_data_source.dart';
import '../../data/models/user_models.dart' as um;

/// 用户资料仓储：聚合本地数据库与远端接口，提供“本地优先 + 远端刷新”的访问模式。
class UserProfileRepository {
  UserProfileRepository({AppDatabase? database})
      : _local = UserProfileLocalDataSource(database ?? Get.find<AppDatabase>());
  final UserProfileLocalDataSource _local;

  /// 读取本地缓存的用户信息（若无返回 null）。
  Future<um.UserInfo?> readCachedUser(int uid) async {
    final row = await _local.getByUid(uid);
    return row?.userJson;
  }

  /// 读取本地缓存的相册（若无返回空列表）。
  Future<List<um.UserAlbum>> readCachedAlbums(int uid) async {
    final row = await _local.getByUid(uid);
    if (row == null) return const <um.UserAlbum>[];
    return List<um.UserAlbum>.from(row.albumsJson);
  }

  /// 从网络拉取用户信息，并回写本地。
  Future<um.UserInfo> fetchRemoteUser(
    int uid, {
    CancelToken? cancelToken,
  }) async {
    final info = await user_req.UserRequest.getUserInfo(
      uid,
      cancelToken: cancelToken,
    );
    await _local.upsertTyped(uid: uid, user: info);
    await _local.pruneExcess(maxCount: 500);
    return info;
  }

  /// 从网络拉取相册，并回写本地。
  Future<List<um.UserAlbum>> fetchRemoteAlbums(
    int uid, {
    CancelToken? cancelToken,
  }) async {
    final res = await album_req.AlbumRequest.getAlbum(
      getUid: uid,
      cancelToken: cancelToken,
    );
    final albums = res.albums;
    await _local.upsertTyped(uid: uid, albums: albums);
    await _local.pruneExcess(maxCount: 500);
    return albums;
  }
}
