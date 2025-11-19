import 'package:get/get.dart';
import 'package:pas_11pplg2_04/pages/login_page.dart';
import 'package:pas_11pplg2_04/pages/profil_page.dart';
import 'package:pas_11pplg2_04/pages/register_page.dart';
import 'package:pas_11pplg2_04/pages/splashscreen_page.dart';
import 'routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.loginpage,
      page: () => LoginPage(),
    ),
    GetPage(
      name: AppRoutes.register_page,
      page: () => RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.splashscreen_page,
      page: () => SplashScreenPage(),
    ),
     GetPage(
      name: AppRoutes.ProfilePage,
      page: () => ProfilePage(),
    ),
  ];
}