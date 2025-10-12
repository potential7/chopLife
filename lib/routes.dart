import 'package:chop_life/presentation/screens/home/home.dart';
import 'package:chop_life/presentation/screens/sign_In/Sign_in.dart';
import 'package:chop_life/presentation/screens/signup_flow/phone_signup.dart';
import 'package:chop_life/presentation/screens/signup_flow/sign_up.dart';
import 'package:chop_life/presentation/screens/signup_flow/signup_flow2.dart';
import 'package:chop_life/presentation/screens/signup_flow/signup_flow3.dart';
import 'package:chop_life/presentation/screens/welcome/welcome.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String welcome = '/welcome';
  static const String home = '/home';
  static const String locationPermissionPage = '/locationPermission';
  static const String signUp = '/signUp';
  static const String phoneSignUp = '/phoneSignUp';
  static const String phoneOtp = '/phoneOtp';
  static const String createProfile = '/createProfile';
  static const String signIn = '/SignIn';


  static final routes = [
    GetPage(name: welcome, page: () => const WelcomePage()),
    GetPage(name: home, page: ()=> const Homepage()),
    GetPage(name: signUp, page: ()=> const SignUp()),
    GetPage(name: phoneSignUp, page: ()=> const PhoneSignup()),
    GetPage(name: phoneOtp, page: ()=> const PhoneVerify()),
    GetPage(name: createProfile, page: ()=> const CreateProfile()),
    GetPage(name: signIn, page: ()=> const SignIn()),

  ];
}
