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

class tq4B4tbZI1PF extends GetView<tVxD065hKpcb> {
  const tq4B4tbZI1PF({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            tNFY23bV2I4Z(child: ttEYNxbu9yis()),
            tNFY23bV2I4Z(child: teStO1bGfm8n()),
            tNFY23bV2I4Z(child: tpTYoccj46Vk()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int p7az3VbcoeHD) {
                  controller.onTabSelected(p7az3VbcoeHD);
                  final TabController? l3ISlbbnZheh = DefaultTabController.of(
                    innerCtx,
                  );
                  l3ISlbbnZheh?.animateTo(p7az3VbcoeHD);
                },
                unselectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tz1sjEkoScd.textColorText6,
                ),
                selectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tz1sjEkoScd.primaryColorPrimary,
                ),
                selectedItemColor: tz1sjEkoScd.primaryColorPrimary,
                unselectedItemColor: tz1sjEkoScd.textColorText6,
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
                    label: tisVcXJ1jBw.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _tWQ8I12iJuR(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _tWQ8I12iJuR(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: tisVcXJ1jBw.tabMessage.tr,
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
                    label: tisVcXJ1jBw.tabMe.tr,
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

class _tWQ8I12iJuR extends StatelessWidget {
  final Widget icon;
  const _tWQ8I12iJuR({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = tW7wmzbIf5vu.to.totalUnread.value;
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
                          39,
                          70,
                          182,
                          76,
                          58,
                          90,
                          251,
                          205,
                          253,
                          125,
                          203,
                          190
                        ], <int>[
                          181,
                          111,
                          136
                        ], <int>[
                          13,
                          120,
                          71,
                          161,
                          175,
                          178,
                          21,
                          197,
                          32,
                          238,
                          10,
                          59,
                          200,
                          32,
                          176,
                          188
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
