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
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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

class t7Zt5EfMHqW extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<eKjFZlcBUW2V> from = Rxn<eKjFZlcBUW2V>();

  final RxBool loading = false.obs;
  final Rxn<um.tvgsvvbO9lMhb> user = Rxn<um.tvgsvvbO9lMhb>();
  final RxList<um.tQWmffbIaiJ> albums = <um.tQWmffbIaiJ>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.tYWlzvbHb9J7> onlineStatus = Rxn<osm.tYWlzvbHb9J7>();

  Timer? _fyTTajKywHT;

  @override
  void onInit() {
    super.onInit();
    _mtaATvbCpGci();
    _mHd6wrrbmDe();
    _mJzK5lbsgDab();
    _mLemOsbFlhFkb();
    _m4j0rlbr8hPp();
  }

  void _mtaATvbCpGci() {
    final lWHMgw6W0Lp = Get.arguments;
    if (lWHMgw6W0Lp is Map) {
      final lu8BBkbGQO30 = lWHMgw6W0Lp[_obfStr(<int>[
        107,
        201,
        216,
        202,
        18,
        144,
        128,
        193,
        228,
        200,
        239,
        215
      ], <int>[
        237,
        132,
        137
      ], <int>[
        222,
        17,
        67,
        188,
        210,
        167,
        59,
        18,
        12,
        67,
        2,
        18,
        170,
        242,
        177,
        37
      ])];
      if (lu8BBkbGQO30 is int)
        uid.value = lu8BBkbGQO30;
      else if (lu8BBkbGQO30 is num) uid.value = lu8BBkbGQO30.toInt();
      final lBlUqpcE5wO4 = lWHMgw6W0Lp[_obfStr(<int>[
        218,
        236,
        216,
        4,
        235,
        78,
        131,
        100,
        112,
        53,
        71,
        198
      ], <int>[
        155,
        114,
        123,
        222
      ], <int>[
        21,
        54,
        236,
        142,
        202,
        88,
        215,
        166,
        160,
        132,
        64,
        119,
        34,
        222,
        89,
        109
      ])];
      if (lBlUqpcE5wO4 is eKjFZlcBUW2V) {
        from.value = lBlUqpcE5wO4;
      } else if (lBlUqpcE5wO4 is int) {
        from.value = eKjFZlcBUW2V.fromJson(lBlUqpcE5wO4);
      }
    }
  }

  Future<void> _mHd6wrrbmDe() async {
    final lEpg3lbIGNBi = uid.value;
    if (lEpg3lbIGNBi == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final lCmKWCbHceAJ = await tehbqEbJQ2fn.getUserInfo(lEpg3lbIGNBi);
      user.value = lCmKWCbHceAJ;
    } catch (e, s) {
      vSHuVqccsSzm.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _mJzK5lbsgDab() async {
    final lm9I7zTFCp3 = uid.value;
    if (lm9I7zTFCp3 == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final lfre4Sbxtblt = await tSzwGKjY3su.getAlbum(getUid: lm9I7zTFCp3);
      albums.assignAll(lfre4Sbxtblt.albums);
    } catch (e, s) {
      vSHuVqccsSzm.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _m4j0rlbr8hPp() async {
    final lvHQ0SFvW3g = uid.value;
    if (lvHQ0SFvW3g == null) return;
    try {
      final lNCnz9big8vY = await try4fWuikfY.refresh(uids: [lvHQ0SFvW3g]);
      if (lNCnz9big8vY.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final lha6WSFmhdE = lNCnz9big8vY.firstWhere(
          (pyqfcWGZ4aq) => pyqfcWGZ4aq.uid == lvHQ0SFvW3g,
          orElse: () => lNCnz9big8vY.first,
        );
        onlineStatus.value = lha6WSFmhdE;
      }
    } catch (e, s) {
      vSHuVqccsSzm.e('Load online status failed: $e', e, s);
    }
  }

  void _mLemOsbFlhFkb() {
    _fyTTajKywHT?.cancel();
    _fyTTajKywHT = Timer.periodic(
        const Duration(seconds: 30), (_pb8QQ93KtMj) => _m4j0rlbr8hPp());
  }

  @override
  void onClose() {
    _fyTTajKywHT?.cancel();
    super.onClose();
  }
}
