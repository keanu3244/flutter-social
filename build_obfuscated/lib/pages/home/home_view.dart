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

class tjM1mvbydLzf extends GetView<tqKzpdbSDI6M> {
  const tjM1mvbydLzf({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            t8gppLbggDv0(child: tfppnGbqr0xw()),
            t8gppLbggDv0(child: tG3dYybrMIr7()),
            t8gppLbggDv0(child: truUkpbiczc3()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int pAi3eEbGuw6ab) {
                  controller.onTabSelected(pAi3eEbGuw6ab);
                  final TabController? lhxooYy4ip8 = DefaultTabController.of(
                    innerCtx,
                  );
                  lhxooYy4ip8?.animateTo(pAi3eEbGuw6ab);
                },
                unselectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tvk8DE0tZLG.textColorText6,
                ),
                selectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tvk8DE0tZLG.primaryColorPrimary,
                ),
                selectedItemColor: tvk8DE0tZLG.primaryColorPrimary,
                unselectedItemColor: tvk8DE0tZLG.textColorText6,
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
                    label: t6OiTSG7jKr.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _tU4kwVPHSwb(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _tU4kwVPHSwb(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: t6OiTSG7jKr.tabMessage.tr,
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
                    label: t6OiTSG7jKr.tabMe.tr,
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

class _tU4kwVPHSwb extends StatelessWidget {
  final Widget icon;
  const _tU4kwVPHSwb({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = tDblo4bvGYJib.to.totalUnread.value;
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
                          21,
                          80,
                          6,
                          75,
                          140,
                          181,
                          131,
                          162,
                          144,
                          59,
                          29,
                          99
                        ], <int>[
                          74,
                          187,
                          104
                        ], <int>[
                          103,
                          17,
                          213,
                          45,
                          87,
                          147,
                          126,
                          181,
                          168,
                          28,
                          35,
                          112,
                          117,
                          148,
                          131,
                          28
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
