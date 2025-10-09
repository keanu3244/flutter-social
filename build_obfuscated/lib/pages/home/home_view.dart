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

class ty7OHpcv0pk4 extends GetView<tAkIlg219ecb> {
  const ty7OHpcv0pk4({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            tFhOrFbDam4gb(child: tgnW4GbvfLOab()),
            tFhOrFbDam4gb(child: trOFTKbJZcXab()),
            tFhOrFbDam4gb(child: tpyorJbFRdZA()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int pDmevMbUaj69) {
                  controller.onTabSelected(pDmevMbUaj69);
                  final TabController? laM4YfbwEtJl = DefaultTabController.of(
                    innerCtx,
                  );
                  laM4YfbwEtJl?.animateTo(pDmevMbUaj69);
                },
                unselectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tpjps1OZ9Qgb.textColorText6,
                ),
                selectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tpjps1OZ9Qgb.primaryColorPrimary,
                ),
                selectedItemColor: tpjps1OZ9Qgb.primaryColorPrimary,
                unselectedItemColor: tpjps1OZ9Qgb.textColorText6,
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
                    label: tmECPabagQRf.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _t8dcukbwgIBW(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _t8dcukbwgIBW(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: tmECPabagQRf.tabMessage.tr,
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
                    label: tmECPabagQRf.tabMe.tr,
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

class _t8dcukbwgIBW extends StatelessWidget {
  final Widget icon;
  const _t8dcukbwgIBW({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = tZDbEobVy2Cc.to.totalUnread.value;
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
                          67,
                          53,
                          211,
                          38,
                          185,
                          11,
                          199,
                          253,
                          82,
                          1,
                          179,
                          114
                        ], <int>[
                          14,
                          197,
                          169
                        ], <int>[
                          97,
                          197,
                          161,
                          86,
                          32,
                          105,
                          9,
                          24,
                          11,
                          0,
                          178,
                          152,
                          185,
                          30,
                          21,
                          236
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
