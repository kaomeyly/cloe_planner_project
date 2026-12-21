import 'package:cloe_planner_project/app/auth/forget_pwd/forget_pwd_view.dart';
import 'package:cloe_planner_project/app/auth/login_screen/login_screen_view.dart';
import 'package:cloe_planner_project/app/auth/new_pwd_screen/new_pwd_screen_view.dart';
import 'package:cloe_planner_project/app/auth/resigter_screen/resigter_screen_view.dart';
import 'package:cloe_planner_project/app/auth/success_screen/success_screen_view.dart';
import 'package:cloe_planner_project/app/auth/variety_otp_email/variety_otp_email_view.dart';
import 'package:cloe_planner_project/app/auth/variety_otp_forget_pwd/variety_otp_forget_pwd_view.dart';
import 'package:cloe_planner_project/app/routes/app_routes.dart';
import 'package:cloe_planner_project/app/screens/calendar_screen/canlendar_screen/canlendar_screen_view.dart';
import 'package:cloe_planner_project/app/screens/home_screen/home_screen/home_screen_view.dart';
import 'package:cloe_planner_project/app/screens/profile/profile_screen/profile_screen_view.dart';
import 'package:cloe_planner_project/app/screens/record/record_screen/record_screen_view.dart';
import 'package:cloe_planner_project/app/screens/splash_screen/splash_screen_view.dart';
import 'package:cloe_planner_project/app/screens/task/add_task_screen/add_task_screen_view.dart';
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
    GetPage(
      name: AppRoutes.forgetPassword,
      page: () => ForgetPwdView(),
      binding: ForgetPwdViewBinding(),
    ),
    GetPage(
      name: AppRoutes.varietyOtpEmail,
      page: () => VarietyOtpEmailView(),
      binding: VarietyOtpEmailViewBinding(),
    ),
    GetPage(
      name: AppRoutes.varietyOtpForgetPwd,
      page: () => VarietyOtpForgetPwdView(),
      binding: VarietyOtpForgetPwdViewBinding(),
    ),
    GetPage(
      name: AppRoutes.newPassword,
      page: () => NewPwdScreenView(),
      binding: NewPwdScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.successPwd,
      page: () => SuccessScreenView(),
      binding: SuccessScreenViewBinding(),
    ),

    //homescreen
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => HomeScreenView(),
      binding: HomeScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.canlendarScreen,
      page: () => CanlendarScreenView(),
      binding: CanlendarScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.profileScreen,
      page: () => ProfileScreenView(),
      binding: ProfileScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.recordScreen,
      page: () => RecordScreenView(),
      binding: RecordScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.recordScreen,
      page: () => RecordScreenView(),
      binding: RecordScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.addTaskScreen,
      page: () => AddTaskScreenView(),
      binding: AddTaskScreenViewBinding(),
    ),
  ];
}
