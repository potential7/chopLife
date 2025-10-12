import 'package:chop_life/core/colors.dart';
import 'package:chop_life/presentation/providers/step_provider.dart';
import 'package:chop_life/routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/logo_widget.dart';
import '../../../widgets/progress_indicator.dart';
import '../../../widgets/text_field.dart';

class PhoneSignup extends StatelessWidget {
  const PhoneSignup({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StepProvider>(context, listen: false);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColor.primaryColor),
          onPressed: () {

            Get.back();
          }

        ),
        centerTitle: true,

        title: Text(
          "Setup Yours Profile",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          Consumer<StepProvider>(
            builder: (context, provider, _) {
              return StepCircle(step: provider.currentStep);
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 20),
                    Center(
                      child: Transform.scale(
                        scale: 0.8,
                        child: LogoWidget(color: AppColor.primaryColor),
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Contact Details",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Just enter your email and phone number to get started",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColor.lightGrey,
                      ),
                    ),
                    SizedBox(height: 30),
                    CustomTextField( hintText: 'Email Address',),
                    SizedBox(height: 30),
                    IntlCustomTextField(text: 'Phone Number'),

                    SizedBox(height: 250),
                    CustomButton(
                      text: 'SIGN UP',
                      onTap: () {
                        Get.toNamed(AppRoutes.phoneOtp);
                        provider.nextStep();
                      },
                      type: ButtonType.secondary,
                    ),
                    SizedBox(height: 20),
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
                              ..onTap = () {

                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
