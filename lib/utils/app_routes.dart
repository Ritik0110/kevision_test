import 'package:get/get.dart';

import '../UI/home_page/home_page.dart';
import '../UI/login/login_screen.dart';

class AppRoutes{
  static const String login = "/login";
  static const String homeScreen = "/homeScreen";

  static List<GetPage> pages =[
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: homeScreen, page: () => const HomePage()),
  ];
}
