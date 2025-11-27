import 'package:final_project/core/constant/routes.dart';
import 'package:final_project/view/screens/homepgae.dart';
import 'package:final_project/view/screens/login_screen.dart';
import 'package:final_project/view/onboarding/screens/onBoarding.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const OnBoarding()),
  GetPage(name: AppRoute.login, page: () => const LoginScreen()),
  GetPage(name: AppRoute.homepage, page: () => const HomePgae()),
];
