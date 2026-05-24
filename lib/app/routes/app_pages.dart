import 'package:get/get.dart';
import 'package:next_gen/app/modules/home/views/landing_transition_view.dart';

import '../modules/common/bindings/common_binding.dart';
import '../modules/common/views/common_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/signin/bindings/signin_binding.dart';
import '../modules/signin/views/signin_view.dart';
import '../modules/tell_us_about_you/bindings/tell_us_about_you_binding.dart';
import '../modules/tell_us_about_you/views/tell_us_about_you_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LANDING_TRANSITION,
      page: () => const LandingTransitionView(),
    ),
    GetPage(
      name: _Paths.COMMON,
      page: () => const CommonView(),
      binding: CommonBinding(),
    ),
    GetPage(
      name: _Paths.SIGNIN,
      page: () => const SigninView(),
      binding: SigninBinding(),
    ),
    GetPage(
      name: _Paths.TELL_US_ABOUT_YOU,
      page: () => const TellUsAboutYouView(),
      binding: TellUsAboutYouBinding(),
    ),
  ];
}
