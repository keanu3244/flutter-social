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

class tYIbkEbSU0TY extends GetView<tplAnW8vLFV> {
  const tYIbkEbSU0TY({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            taj6wBbbHdPdb(child: tuY3dDbSOqho()),
            taj6wBbbHdPdb(child: tAnjLmcWm3W9()),
            taj6wBbbHdPdb(child: tMQHXYbt0EeY()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int pB6GpncXDDab) {
                  controller.onTabSelected(pB6GpncXDDab);
                  final TabController? l0hCMdbhXwdh = DefaultTabController.of(
                    innerCtx,
                  );
                  l0hCMdbhXwdh?.animateTo(pB6GpncXDDab);
                },
                unselectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tIXeTWSySql.textColorText6,
                ),
                selectedLabelStyle: TextStyle(
                  fontSize: 12,
                  color: tIXeTWSySql.primaryColorPrimary,
                ),
                selectedItemColor: tIXeTWSySql.primaryColorPrimary,
                unselectedItemColor: tIXeTWSySql.textColorText6,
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
                    label: tfuIwebYMTlw.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _tW5H8Goib0N(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _tW5H8Goib0N(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: tfuIwebYMTlw.tabMessage.tr,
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
                    label: tfuIwebYMTlw.tabMe.tr,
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

class _tW5H8Goib0N extends StatelessWidget {
  final Widget icon;
  const _tW5H8Goib0N({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = tLrLRscOpOq6.to.totalUnread.value;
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
                          47,
                          122,
                          185,
                          154,
                          138,
                          154,
                          15,
                          176,
                          17,
                          199,
                          111,
                          223
                        ], <int>[
                          195,
                          203,
                          72
                        ], <int>[
                          75,
                          24,
                          241,
                          5,
                          140,
                          150,
                          129,
                          237,
                          167,
                          74,
                          230,
                          225,
                          198,
                          55,
                          3,
                          239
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
