import 'package:chop_life/routes.dart';
import 'package:chop_life/widgets/custom_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/logo_widget.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Transform.scale(
                scale: 0.5,
                child: LogoWidget(color: Color(0xFFF62316)),
              ),
            ),
            SizedBox(height: 20,),
            // Image(image: AssetImage('assets/images/signup.png')),
            Image.asset("assets/images/signup.png"),
            SizedBox(height: 20),
            CustomButton(text: "Sign up with phone number", onTap: () {
                  Get.toNamed(AppRoutes.phoneSignUp);
            }),
            SizedBox(height: 40),
            FractionallySizedBox(
              widthFactor: 0.65,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.black, Colors.transparent],
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      'or',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.black],
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 60),
            socialButton(
              text: 'Continue with apple',
              imagePath: 'assets/images/apple.png',
              onTap: () {},
            ),
            SizedBox(height: 20),
            socialButton(
              text: 'Continue with google',
              imagePath: 'assets/images/google.png',
              onTap: () {},
            ),
            SizedBox(height: 80),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBCBCBC),
                ),
                children: [
                  TextSpan(text: 'Already have an account? '),
                  TextSpan(
                    text: 'Sign In',
                    style: TextStyle(color: Color(0xFF90C23B)),
                    recognizer: TapGestureRecognizer()
                      ..onTap=(){
                      Get.toNamed(AppRoutes.phoneSignUp);
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
