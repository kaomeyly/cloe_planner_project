import 'package:cloe_planner_project/app/auth/login_screen/login_screen_view.dart';
import 'package:cloe_planner_project/app/auth/resigter_screen/resigter_screen_view.dart';
import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/screens/splash_screen/splash_screen_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static List<GetPage<dynamic>> getPages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreenView(),
      binding: SplashScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreenView(),
      binding: LoginScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => ResigterScreenView(),
      binding: ResigterScreenViewBinding(),
    ),
  ];
}
