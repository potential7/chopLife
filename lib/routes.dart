import 'package:chop_life/presentation/screens/home/home.dart';
import 'package:chop_life/presentation/screens/signup/sign_up.dart';
import 'package:chop_life/presentation/screens/welcome/welcome.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String welcome = '/welcome';
  static const String home = '/home';
  static const String locationPermissionPage = '/locationPermission';
  static const String signUp = '/signUp';

  static final routes = [
    GetPage(name: welcome, page: () => const WelcomePage()),
    GetPage(name: home, page: ()=> const Homepage()),
    GetPage(name: signUp, page: ()=> const SignUp())
  ];
}
