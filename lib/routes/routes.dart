import 'package:flutter/material.dart';
import 'package:pas_11pplg2_04/pages/favourite.page.dart';
import 'package:pas_11pplg2_04/pages/home.page.dart';
import 'package:pas_11pplg2_04/pages/login_page.dart';
import 'package:pas_11pplg2_04/pages/profil_page.dart';
import 'package:pas_11pplg2_04/pages/register_page.dart';
import 'package:pas_11pplg2_04/pages/splashscreen_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (_) => const LoginPage(),
    '/login': (_) => const LoginPage(),
    '/register': (_) => const RegisterPage(),
    '/home': (_) => const HomePage(),
    '/favorites': (_) => const FavoritePage(),
    '/profile': (_) => const ProfilePage(),
    "/splash": (context) => const SplashPage(),
  };
}