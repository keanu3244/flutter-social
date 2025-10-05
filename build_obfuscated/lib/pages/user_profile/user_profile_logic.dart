import 'package:get/get.dart';
import 'dart:async';

import '../../core/logger/app_logger.dart';
import '../../core/http/request/user.dart';
import '../../core/http/request/album.dart';
import '../../core/http/request/online_status.dart';
import '../../constants/to_user_profile_from.dart';
import '../../data/models/user_models.dart' as um;
import '../../data/models/online_status_models.dart' as osm;

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

class t52jqRFVha7 extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<emIITncYZNOjb> from = Rxn<emIITncYZNOjb>();

  final RxBool loading = false.obs;
  final Rxn<um.tAZ5r0bEhciV> user = Rxn<um.tAZ5r0bEhciV>();
  final RxList<um.tKcBO2mrCM1> albums = <um.tKcBO2mrCM1>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.tEoriubLK6AS> onlineStatus = Rxn<osm.tEoriubLK6AS>();

  Timer? _fq34Pulc8e8;

  @override
  void onInit() {
    super.onInit();
    _mEPadDbBXWE3();
    _mVGhW9DmovW();
    _mllm32P50Jn();
    _mzF4Ulbmgm1P();
    _mBN3F2bXXYWo();
  }

  void _mEPadDbBXWE3() {
    final let0hJtZAYN = Get.arguments;
    if (let0hJtZAYN is Map) {
      final lb0un07S0cd = let0hJtZAYN[_obfStr(<int>[
        26,
        250,
        156,
        110,
        202,
        114,
        177,
        119,
        108,
        86,
        71,
        115
      ], <int>[
        211,
        114,
        217
      ], <int>[
        200,
        151,
        7,
        117,
        66,
        115,
        101,
        50,
        240,
        6,
        26,
        82,
        173,
        95,
        152,
        13
      ])];
      if (lb0un07S0cd is int)
        uid.value = lb0un07S0cd;
      else if (lb0un07S0cd is num) uid.value = lb0un07S0cd.toInt();
      final ldOA2obzhZE6 = let0hJtZAYN[_obfStr(<int>[
        214,
        75,
        152,
        186,
        21,
        79,
        51,
        179,
        214,
        243,
        93,
        153
      ], <int>[
        223,
        149,
        22,
        245
      ], <int>[
        238,
        244,
        115,
        192,
        144,
        106,
        138,
        160,
        77,
        218,
        61,
        241,
        1,
        35,
        247,
        44
      ])];
      if (ldOA2obzhZE6 is emIITncYZNOjb) {
        from.value = ldOA2obzhZE6;
      } else if (ldOA2obzhZE6 is int) {
        from.value = emIITncYZNOjb.fromJson(ldOA2obzhZE6);
      }
    }
  }

  Future<void> _mVGhW9DmovW() async {
    final llTjFVbar348 = uid.value;
    if (llTjFVbar348 == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final lqO4mzbLbs2cb = await t2uOfkc3ptsC.getUserInfo(llTjFVbar348);
      user.value = lqO4mzbLbs2cb;
    } catch (e, s) {
      vnjXehcyxKuH.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _mllm32P50Jn() async {
    final lnl8mzJqtLO = uid.value;
    if (lnl8mzJqtLO == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final lh34B1bl9DSib = await thYoqx0TvJeb.getAlbum(getUid: lnl8mzJqtLO);
      albums.assignAll(lh34B1bl9DSib.albums);
    } catch (e, s) {
      vnjXehcyxKuH.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _mBN3F2bXXYWo() async {
    final lMX7WmZn2wfb = uid.value;
    if (lMX7WmZn2wfb == null) return;
    try {
      final lyAb9dcPLuTL = await tRVD4BSlZl7.refresh(uids: [lMX7WmZn2wfb]);
      if (lyAb9dcPLuTL.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final lVDCJ1ry4KR = lyAb9dcPLuTL.firstWhere(
          (povl82zbTjH) => povl82zbTjH.uid == lMX7WmZn2wfb,
          orElse: () => lyAb9dcPLuTL.first,
        );
        onlineStatus.value = lVDCJ1ry4KR;
      }
    } catch (e, s) {
      vnjXehcyxKuH.e('Load online status failed: $e', e, s);
    }
  }

  void _mzF4Ulbmgm1P() {
    _fq34Pulc8e8?.cancel();
    _fq34Pulc8e8 = Timer.periodic(
        const Duration(seconds: 30), (_purwZuSCfoZ) => _mBN3F2bXXYWo());
  }

  @override
  void onClose() {
    _fq34Pulc8e8?.cancel();
    super.onClose();
  }
}
