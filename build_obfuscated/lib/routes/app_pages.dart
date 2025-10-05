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

class tHcRZHiHdZy {
  tHcRZHiHdZy._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(
        name: t7yBzhbD4Xny.splash,
        page: () => const tx9hVchc2wP(),
        transition: Transition.cupertino),
    GetPage(
      name: t7yBzhbD4Xny.login,
      page: () => const tNs74abmdVmM(),
      binding: t8Gjgic5QGAT(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: t7yBzhbD4Xny.home,
      page: () => const tYIbkEbSU0TY(),
      binding: twXPutbFqB8A(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: t7yBzhbD4Xny.detail,
      page: () => const tseja6NwSDQ(),
      binding: tvjWlLbh5My6(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: t7yBzhbD4Xny.userProfile,
      page: () => const tjyeMtcgvLFo(),
      binding: tIHzXucHVG3ab(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: t7yBzhbD4Xny.videoCall,
      page: () => const t2x3i7bBnKeM(),
      binding: t8MwYQb3ROxI(),
      transition: Transition.cupertino,
    ),
    GetPage(
        name: t7yBzhbD4Xny.h5B,
        page: () => const tsocjpbosoPcb(),
        binding: tfxZJv7koxH(),
        transition: Transition.cupertino),
    GetPage(
      name: t7yBzhbD4Xny.settings,
      page: () => const t0DJbWbhvVTjb(),
      binding: twMiT70lBom(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: t7yBzhbD4Xny.language,
      page: () => const tyXWKHbMR1vf(),
      binding: ttx18BkqbtP(),
      transition: Transition.cupertino,
    ),
  ];
}
