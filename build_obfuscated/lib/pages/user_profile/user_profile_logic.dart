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
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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

class tBkBzHmboCD extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<ewBaIqc6mpJeb> from = Rxn<ewBaIqc6mpJeb>();

  final RxBool loading = false.obs;
  final Rxn<um.tWIu9pcGQhyz> user = Rxn<um.tWIu9pcGQhyz>();
  final RxList<um.tcsGubZBsmV> albums = <um.tcsGubZBsmV>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.twHGGBbxLhFK> onlineStatus = Rxn<osm.twHGGBbxLhFK>();

  Timer? _ftaT2abkDiCeb;

  @override
  void onInit() {
    super.onInit();
    _mf7rW0b2jRIkb();
    _mhPjrgbsaEKY();
    _mftkUtjrII7();
    _m6aD8ccjvM7b();
    _mu2VG5bkWPccb();
  }

  void _mf7rW0b2jRIkb() {
    final lar3DMnvo8z = Get.arguments;
    if (lar3DMnvo8z is Map) {
      final lW5NoICLXmbb = lar3DMnvo8z[_obfStr(<int>[
        184,
        72,
        198,
        11,
        7,
        78,
        137,
        67,
        40,
        189,
        100,
        174
      ], <int>[
        236,
        112,
        251
      ], <int>[
        182,
        51,
        47,
        249,
        178,
        157,
        127,
        229,
        78,
        145,
        93,
        48,
        190,
        157,
        170,
        166
      ])];
      if (lW5NoICLXmbb is int)
        uid.value = lW5NoICLXmbb;
      else if (lW5NoICLXmbb is num) uid.value = lW5NoICLXmbb.toInt();
      final l12nwqcV9Mj6 = lar3DMnvo8z[_obfStr(<int>[
        104,
        190,
        207,
        247,
        204,
        63,
        6,
        249,
        27,
        65,
        98,
        252
      ], <int>[
        90,
        136,
        63,
        117
      ], <int>[
        189,
        67,
        141,
        79,
        16,
        174,
        61,
        40,
        243,
        163,
        103,
        54,
        29,
        223,
        123,
        155
      ])];
      if (l12nwqcV9Mj6 is ewBaIqc6mpJeb) {
        from.value = l12nwqcV9Mj6;
      } else if (l12nwqcV9Mj6 is int) {
        from.value = ewBaIqc6mpJeb.fromJson(l12nwqcV9Mj6);
      }
    }
  }

  Future<void> _mhPjrgbsaEKY() async {
    final lY2rHtbdYU3s = uid.value;
    if (lY2rHtbdYU3s == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final lHO2FbcLnVXp = await tgrrOxbj6AGw.getUserInfo(lY2rHtbdYU3s);
      user.value = lHO2FbcLnVXp;
    } catch (e, s) {
      vqdF1kc30Sokb.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _mftkUtjrII7() async {
    final liHoe6jiBEI = uid.value;
    if (liHoe6jiBEI == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final l5WukybBJ0ap = await tZcJjOI4i2u.getAlbum(getUid: liHoe6jiBEI);
      albums.assignAll(l5WukybBJ0ap.albums);
    } catch (e, s) {
      vqdF1kc30Sokb.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _mu2VG5bkWPccb() async {
    final lL1gIgzdO35 = uid.value;
    if (lL1gIgzdO35 == null) return;
    try {
      final l5OHduc3nmup = await t13USAxB3RQ.refresh(uids: [lL1gIgzdO35]);
      if (l5OHduc3nmup.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final lZCpCbtG7Oc = l5OHduc3nmup.firstWhere(
          (pOgN7gSrJAgb) => pOgN7gSrJAgb.uid == lL1gIgzdO35,
          orElse: () => l5OHduc3nmup.first,
        );
        onlineStatus.value = lZCpCbtG7Oc;
      }
    } catch (e, s) {
      vqdF1kc30Sokb.e('Load online status failed: $e', e, s);
    }
  }

  void _m6aD8ccjvM7b() {
    _ftaT2abkDiCeb?.cancel();
    _ftaT2abkDiCeb = Timer.periodic(
        const Duration(seconds: 30), (_pBZAaoq1PMM) => _mu2VG5bkWPccb());
  }

  @override
  void onClose() {
    _ftaT2abkDiCeb?.cancel();
    super.onClose();
  }
}
