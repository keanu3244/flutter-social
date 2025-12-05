import 'package:get/get.dart';
import 'package:inke_1v1_demo/pages/h5_web/view.dart';
import 'package:inke_1v1_demo/pages/game_web/game_web_view.dart';

import '../pages/chat/chat_arguments.dart';
import '../pages/chat/chat_view.dart';
import '../pages/user_profile/user_profile_binding.dart';
import '../pages/user_profile/user_profile_view.dart';
import '../pages/home/home_binding.dart';
import '../pages/home/home_view.dart';
import '../pages/settings/settings_binding.dart';
import '../pages/settings/settings_view.dart';
import '../pages/about_us/about_us_binding.dart';
import '../pages/about_us/about_us_view.dart';
import '../pages/language/language_binding.dart';
import '../pages/language/language_view.dart';
import '../pages/login/login_binding.dart';
import '../pages/login/login_view.dart';
import '../pages/phone_login/phone_login_binding.dart';
import '../pages/phone_login/phone_login_view.dart';
import '../pages/splash/splash_view.dart';
import '../pages/profile_edit/profile_edit_binding.dart';
import '../pages/profile_edit/profile_edit_view.dart';
import '../pages/text_edit/text_edit_binding.dart';
import '../pages/text_edit/text_edit_view.dart';
import '../pages/first_charge/first_charge_rule_view.dart';
import '../pages/call/call_ringing_binding.dart';
import '../pages/call/call_ringing_view.dart';
import '../pages/call/call_incall_binding.dart';
import '../pages/call/call_incall_view.dart';
import '../pages/coin_store/coin_store_binding.dart';
import '../pages/coin_store/coin_store_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoute.splash.path,
      page: () => const SplashView(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.chat.path,
      page: () {
        final dynamic raw = Get.arguments;
        if (raw is! ChatArguments) {
          throw ArgumentError(
            'Chat route requires ChatArguments. Received: ${raw.runtimeType}',
          );
        }
        return ChatView(args: raw);
      },
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.login.path,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: AppRoute.phoneLogin.path,
      page: () => const PhoneLoginView(),
      binding: PhoneLoginBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.home.path,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.userProfile.path,
      page: () => const UserProfileView(),
      binding: UserProfileBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.callRinging.path,
      page: () => const CallRingingView(),
      binding: CallRingingBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.callInCall.path,
      page: () => const CallInCallView(),
      binding: CallInCallBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.h5web.path,
      page: () => const H5WebPage(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.gameWeb.path,
      // 需每次创建新实例，避免 WebView 复用导致 PlatformView 冲突
      page: () => GameWebViewPage(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.coinStore.path,
      page: () => const CoinStoreView(),
      binding: CoinStoreBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.settings.path,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.aboutUs.path,
      page: () => const AboutUsView(),
      binding: AboutUsBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.language.path,
      page: () => const LanguageView(),
      binding: LanguageBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.profileEdit.path,
      page: () => const ProfileEditView(),
      binding: ProfileEditBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.textEdit.path,
      page: () => const TextEditView(),
      binding: TextEditBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: AppRoute.firstChargeRule.path,
      page: () => const FirstChargeRuleView(),
      transition: Transition.cupertino,
    ),
  ];
}
