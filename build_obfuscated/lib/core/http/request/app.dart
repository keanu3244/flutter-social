import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class tUuNjrca1HPL {
  static final tEeY76bzJVcw _fE1IX0lvzGP = tEeY76bzJVcw();

  static Future<tkgBarbAzwp1> getActivityConfig(
      {required eiTaFucJInjB type}) async {
    return _fE1IX0lvzGP.postDataOrThrow<tkgBarbAzwp1>(
      tjmGnMpsIth.activityConfig,
      data: {'type': type.code},
      fromJson: (pPmbzfbzrxnc) =>
          tkgBarbAzwp1.fromJson(pPmbzfbzrxnc as Map<String, dynamic>),
    );
  }
}
