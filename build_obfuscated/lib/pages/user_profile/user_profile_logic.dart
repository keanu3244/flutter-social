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
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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

class tBtyr3f8cUo extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<eeA1fTb4Dwzfb> from = Rxn<eeA1fTb4Dwzfb>();

  final RxBool loading = false.obs;
  final Rxn<um.tfsDHRbSDiIH> user = Rxn<um.tfsDHRbSDiIH>();
  final RxList<um.tPKrIhbHSnQk> albums = <um.tPKrIhbHSnQk>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.t7r84tcQon3ib> onlineStatus = Rxn<osm.t7r84tcQon3ib>();

  Timer? _fVuVMibjuTFm;

  @override
  void onInit() {
    super.onInit();
    _m6WwqmcomNOu();
    _mtKesH34ac1();
    _m3SbnvmDfly();
    _mWMedFbye0UE();
    _mahCGsbhoDVb();
  }

  void _m6WwqmcomNOu() {
    final lDXZfXMkaMW = Get.arguments;
    if (lDXZfXMkaMW is Map) {
      final laK3qQMguoP = lDXZfXMkaMW[_obfStr(<int>[
        45,
        236,
        250,
        40,
        222,
        19,
        53,
        166,
        92,
        97,
        147,
        208
      ], <int>[
        205,
        149,
        185
      ], <int>[
        253,
        191,
        14,
        66,
        70,
        29,
        29,
        75,
        232,
        202,
        27,
        131,
        59,
        33,
        31,
        139
      ])];
      if (laK3qQMguoP is int)
        uid.value = laK3qQMguoP;
      else if (laK3qQMguoP is num) uid.value = laK3qQMguoP.toInt();
      final lqm6gtboUYSs = lDXZfXMkaMW[_obfStr(<int>[
        154,
        89,
        61,
        44,
        11,
        0,
        217,
        190,
        0,
        133,
        91,
        172
      ], <int>[
        81,
        128,
        10,
        182
      ], <int>[
        42,
        183,
        15,
        61,
        211,
        18,
        150,
        255,
        110,
        180,
        77,
        50,
        208,
        233,
        123,
        47
      ])];
      if (lqm6gtboUYSs is eeA1fTb4Dwzfb) {
        from.value = lqm6gtboUYSs;
      } else if (lqm6gtboUYSs is int) {
        from.value = eeA1fTb4Dwzfb.fromJson(lqm6gtboUYSs);
      }
    }
  }

  Future<void> _mtKesH34ac1() async {
    final lChd78buRxwb = uid.value;
    if (lChd78buRxwb == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final ljZsQFbUWoij = await tCzfcucj9Ecl.getUserInfo(lChd78buRxwb);
      user.value = ljZsQFbUWoij;
    } catch (e, s) {
      vQN4V4bC0alI.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _m3SbnvmDfly() async {
    final lOhBs5J9kgV = uid.value;
    if (lOhBs5J9kgV == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final lXUpqgcrHeRd = await tzM5TSt0Bnc.getAlbum(getUid: lOhBs5J9kgV);
      albums.assignAll(lXUpqgcrHeRd.albums);
    } catch (e, s) {
      vQN4V4bC0alI.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _mahCGsbhoDVb() async {
    final lb3tvOcTQ7b = uid.value;
    if (lb3tvOcTQ7b == null) return;
    try {
      final lPncXCbG4ohjb = await t0rPcG58fIq.refresh(uids: [lb3tvOcTQ7b]);
      if (lPncXCbG4ohjb.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final lyty6bb3SQIfb = lPncXCbG4ohjb.firstWhere(
          (pg7Sy4LPjUI) => pg7Sy4LPjUI.uid == lb3tvOcTQ7b,
          orElse: () => lPncXCbG4ohjb.first,
        );
        onlineStatus.value = lyty6bb3SQIfb;
      }
    } catch (e, s) {
      vQN4V4bC0alI.e('Load online status failed: $e', e, s);
    }
  }

  void _mWMedFbye0UE() {
    _fVuVMibjuTFm?.cancel();
    _fVuVMibjuTFm = Timer.periodic(
        const Duration(seconds: 30), (_pgRj9dIig00) => _mahCGsbhoDVb());
  }

  @override
  void onClose() {
    _fVuVMibjuTFm?.cancel();
    super.onClose();
  }
}
