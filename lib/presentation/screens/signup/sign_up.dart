import 'package:chop_life/widgets/custom_button.dart';
import 'package:flutter/material.dart';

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
            // Image(image: AssetImage('assets/images/signup.png')),
            Image.asset("assets/images/signup.png"),
            SizedBox(height: 10),
            CustomButton(text: "Sign up with phone number", onTap: () {}),
            SizedBox(height: 20),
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
            SizedBox(height: 40),
            socialButton(
              text: 'Continue with apple',
              imagePath: 'assets/images/apple.png',
              onTap: () {},
            ),
            SizedBox(height: 20,),
            socialButton(
              text: 'Continue with google',
              imagePath: 'assets/images/google.png',
              onTap: () {},
            ),

          ],
        ),
      ),
    );
  }
}
