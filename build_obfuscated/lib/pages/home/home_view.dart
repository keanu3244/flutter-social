import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import 'home_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../widgets/keep_alive_wrapper.dart';
import 'tab_view/video_tab/video_tab_view.dart';
import 'tab_view/message_tab/message_tab_view.dart';
import 'tab_view/me_tab/me_tab_view.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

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

class tCs6eXbkPlvN extends GetView<tSAbahboITV4> {
  const tCs6eXbkPlvN({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            tqrY8ybCVhyq(child: tpxTbsc70dIL()),
            tqrY8ybCVhyq(child: tUyVH6bTkJZY()),
            tqrY8ybCVhyq(child: tI2cZIb56iE3()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int pSw0nhczfCrE) {
                  controller.onTabSelected(pSw0nhczfCrE);
                  final TabController? lWHSDcbWZnO1 = DefaultTabController.of(
                    innerCtx,
                  );
                  lWHSDcbWZnO1?.animateTo(pSw0nhczfCrE);
                },
                unselectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tLr9G3OziNf.textColorText6,
                ),
                selectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tLr9G3OziNf.primaryColorPrimary,
                ),
                selectedItemColor: tLr9G3OziNf.primaryColorPrimary,
                unselectedItemColor: tLr9G3OziNf.textColorText6,
                type: BottomNavigationBarType.fixed,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarVideo.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    activeIcon: Assets.images.tabbarVideoActive.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    label: t04d77UscPe.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _tmhcCgbc5QTp(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _tmhcCgbc5QTp(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: t04d77UscPe.tabMessage.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarMe.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    activeIcon: Assets.images.tabbarMeActive.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    label: t04d77UscPe.tabMe.tr,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _tmhcCgbc5QTp extends StatelessWidget {
  final Widget icon;
  const _tmhcCgbc5QTp({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = twkcqicHgzGk.to.totalUnread.value;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          icon,
          if (unread > 0)
            Positioned(
              left: isRtl ? 0 : null,
              right: isRtl ? null : 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  unread > 99
                      ? _obfStr(<int>[
                          198,
                          57,
                          15,
                          121,
                          55,
                          122,
                          209,
                          236,
                          65,
                          233,
                          71,
                          104
                        ], <int>[
                          60,
                          64,
                          193
                        ], <int>[
                          139,
                          146,
                          64,
                          245,
                          199,
                          221,
                          102,
                          89,
                          228,
                          133,
                          6,
                          178,
                          79,
                          161,
                          31,
                          70
                        ])
                      : '$unread',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
