import 'package:chop_life/core/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_button.dart';
import '../../../widgets/logo_widget.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: AppColor.primaryColor),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColor.lightGrey),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                'Skip',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColor.hintText,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.only(top: 10),
              height: 110,
              width: 120,
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: LogoWidget2()),
            ),
            SizedBox(height: 60),
            Text('Enter your number', style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500
            ),),
            SizedBox(height: 60),
            IntlCustomTextField(text: 'Phone number'),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: CustomButton(text: 'SIGN IN', onTap: () {}),
            ),
            SizedBox(height: 20),
            Text(
              'we will send you an SMS for verification',
              style: TextStyle(fontWeight: FontWeight.w500,
              color: AppColor.hintText, fontSize: 11),
            ),
            SizedBox(height: 250,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColor.hintText,
                    height: 1.4,
                  ),
                  children: [
                    const TextSpan(
                      text: 'If you are creating a new account, ',
                    ),
                    TextSpan(
                      text: 'Terms & Conditions ',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // TODO: Handle Terms tap
                        },
                    ),
                    const TextSpan(
                      text: 'and ',
                    ),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // TODO: Handle Privacy Policy tap
                        },
                    ),
                    const TextSpan(
                      text: ' will apply.',
                    ),
                  ],
                ),
              ),
            ),
        
          ],
        ),
      ),
    );
  }
}
