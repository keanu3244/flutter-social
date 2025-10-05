import 'package:get/get.dart';

import '../pages/detail/detail_binding.dart';
import '../pages/detail/detail_view.dart';
import '../pages/user_profile/user_profile_binding.dart';
import '../pages/user_profile/user_profile_view.dart';
import '../pages/home/home_binding.dart';
import '../pages/home/home_view.dart';
import '../pages/h5_b/h5_b_binding.dart';
import '../pages/h5_b/h5_b_view.dart';
import '../pages/settings/settings_binding.dart';
import '../pages/settings/settings_view.dart';
import '../pages/language/language_binding.dart';
import '../pages/language/language_view.dart';
import '../pages/login/login_binding.dart';
import '../pages/login/login_view.dart';
import '../pages/splash/splash_view.dart';
import '../pages/video_call/video_call_binding.dart';
import '../pages/video_call/video_call_view.dart';
import 'app_routes.dart';

class tGG44NiliNC {
  tGG44NiliNC._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(
        name: tSCXRu63Vob.splash,
        page: () => const tG6zj4aDlR(),
        transition: Transition.cupertino),
    GetPage(
      name: tSCXRu63Vob.login,
      page: () => const t05XkbIEAkcb(),
      binding: tA86jOb2VA6fb(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: tSCXRu63Vob.home,
      page: () => const tCs6eXbkPlvN(),
      binding: tHAQ3sc1kUzcb(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: tSCXRu63Vob.detail,
      page: () => const t54zJOGDfIe(),
      binding: tSkT0pbQNF71(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: tSCXRu63Vob.userProfile,
      page: () => const tEEgwkc2hOtI(),
      binding: tsZxLlcRyjLh(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: tSCXRu63Vob.videoCall,
      page: () => const tju6CfcTdgHs(),
      binding: tweyzBbarxLZ(),
      transition: Transition.cupertino,
    ),
    GetPage(
        name: tSCXRu63Vob.h5B,
        page: () => const tzEvhmcHxgXF(),
        binding: tLMzoqMpCzy(),
        transition: Transition.cupertino),
    GetPage(
      name: tSCXRu63Vob.settings,
      page: () => const t6GC4lb7DVHx(),
      binding: tGOb1fbMvEPA(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: tSCXRu63Vob.language,
      page: () => const td6UZMbrQzeab(),
      binding: twC5N5Pg9Bf(),
      transition: Transition.cupertino,
    ),
  ];
}
