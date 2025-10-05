import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class tZxYSocBRtMc {
  static final twC25AbbdGjj _fl646vS7zaC = twC25AbbdGjj();

  static Future<taW4epcNTgRjb> getActivityConfig(
      {required eDILX5bFZ3Vt type}) async {
    return _fl646vS7zaC.postDataOrThrow<taW4epcNTgRjb>(
      tXzjVmTn6Rx.activityConfig,
      data: {'type': type.code},
      fromJson: (pEL2U9ViCTD) =>
          taW4epcNTgRjb.fromJson(pEL2U9ViCTD as Map<String, dynamic>),
    );
  }
}
