import 'package:get/get.dart';

import '../pages/detail/detail_binding.dart';
import '../pages/detail/detail_view.dart';
import '../pages/home/home_binding.dart';
import '../pages/home/home_view.dart';
import '../pages/h5_b/h5_b_binding.dart';
import '../pages/h5_b/h5_b_view.dart';
import '../pages/login/login_binding.dart';
import '../pages/login/login_view.dart';
import '../pages/splash/splash_view.dart';
import '../pages/video_call/video_call_binding.dart';
import '../pages/video_call/video_call_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailView(),
      binding: DetailBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.videoCall,
      page: () => const VideoCallView(),
      binding: VideoCallBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoutes.h5B,
      page: () => const H5BView(),
      binding: H5BBinding(),
      transition: Transition.cupertino,
    ),
  ];
}
