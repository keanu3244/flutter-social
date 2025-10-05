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
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

class tZnyncDUD1N extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<epltJlblN1Bb> from = Rxn<epltJlblN1Bb>();

  final RxBool loading = false.obs;
  final Rxn<um.thAeTqcsThO1> user = Rxn<um.thAeTqcsThO1>();
  final RxList<um.tnlbuySGiYY> albums = <um.tnlbuySGiYY>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.txraizbAJYxR> onlineStatus = Rxn<osm.txraizbAJYxR>();

  Timer? _fkuBwKDMKhhb;

  @override
  void onInit() {
    super.onInit();
    _meVsKmchl1neb();
    _mmYGp4hhDIf();
    _mGEOPLwj9Ebb();
    _m69n2ubtsyzd();
    _mFilXlbXyNdcb();
  }

  void _meVsKmchl1neb() {
    final laOpQJ45G7r = Get.arguments;
    if (laOpQJ45G7r is Map) {
      final l7Rl4iOIoTF = laOpQJ45G7r[_obfStr(<int>[
        179,
        10,
        78,
        218,
        200,
        225,
        130,
        179,
        76,
        182,
        160,
        82
      ], <int>[
        248,
        182,
        242
      ], <int>[
        91,
        245,
        108,
        139,
        146,
        97,
        69,
        176,
        81,
        10,
        182,
        44,
        157,
        76,
        194,
        106
      ])];
      if (l7Rl4iOIoTF is int)
        uid.value = l7Rl4iOIoTF;
      else if (l7Rl4iOIoTF is num) uid.value = l7Rl4iOIoTF.toInt();
      final likqDMbzcntj = laOpQJ45G7r[_obfStr(<int>[
        167,
        39,
        12,
        141,
        167,
        201,
        143,
        237,
        167,
        154,
        150,
        127
      ], <int>[
        57,
        34,
        191,
        103
      ], <int>[
        184,
        191,
        27,
        234,
        239,
        34,
        163,
        86,
        97,
        140,
        162,
        168,
        32,
        146,
        241,
        150
      ])];
      if (likqDMbzcntj is epltJlblN1Bb) {
        from.value = likqDMbzcntj;
      } else if (likqDMbzcntj is int) {
        from.value = epltJlblN1Bb.fromJson(likqDMbzcntj);
      }
    }
  }

  Future<void> _mmYGp4hhDIf() async {
    final lfNqh0bTzs33 = uid.value;
    if (lfNqh0bTzs33 == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final l6fpbAbsuPtG = await tuXMw4bDxFxfb.getUserInfo(lfNqh0bTzs33);
      user.value = l6fpbAbsuPtG;
    } catch (e, s) {
      vv2M49bh76Ol.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _mGEOPLwj9Ebb() async {
    final lNXNngyIuhH = uid.value;
    if (lNXNngyIuhH == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final luauXRbRrLFcb = await tjeIfzobX13.getAlbum(getUid: lNXNngyIuhH);
      albums.assignAll(luauXRbRrLFcb.albums);
    } catch (e, s) {
      vv2M49bh76Ol.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _mFilXlbXyNdcb() async {
    final lXevnCYLvpw = uid.value;
    if (lXevnCYLvpw == null) return;
    try {
      final lRCKeZbwqFifb = await t9dqEVTIPjib.refresh(uids: [lXevnCYLvpw]);
      if (lRCKeZbwqFifb.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final lXq5StrR04D = lRCKeZbwqFifb.firstWhere(
          (pWdBOyUBrGs) => pWdBOyUBrGs.uid == lXevnCYLvpw,
          orElse: () => lRCKeZbwqFifb.first,
        );
        onlineStatus.value = lXq5StrR04D;
      }
    } catch (e, s) {
      vv2M49bh76Ol.e('Load online status failed: $e', e, s);
    }
  }

  void _m69n2ubtsyzd() {
    _fkuBwKDMKhhb?.cancel();
    _fkuBwKDMKhhb = Timer.periodic(
        const Duration(seconds: 30), (_pAgGyOvgXkeb) => _mFilXlbXyNdcb());
  }

  @override
  void onClose() {
    _fkuBwKDMKhhb?.cancel();
    super.onClose();
  }
}
