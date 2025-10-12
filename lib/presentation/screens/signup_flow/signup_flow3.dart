import 'package:chop_life/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../core/colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/progress_indicator.dart';
import '../../../widgets/text_field.dart';
import '../../providers/step_provider.dart';

class CreateProfile extends StatelessWidget {
  const CreateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final stepProvider = context.read<StepProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColor.primaryColor),
          onPressed: () {
            stepProvider.previousStep();
            Get.back();
          },
        ),
        centerTitle: true,
        title: const Text(
          "Setup Your Profile",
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Text(
                "Create your Profile",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Choose your username and password",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColor.lightGrey,
              ),
            ),
            SizedBox(height: 30),
            CustomTextField(hintText: 'Username'),
            SizedBox(height: 20),
            CustomTextField(hintText: 'Password', isPassword: true),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 1,
                runSpacing: 1,
                children: [
                  Text(
                    'By clicking on “Create Profile”, you agree to Choplife’s ',
                    style: TextStyle(
                      color: AppColor.hintText,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  termsCondition(text: 'Terms & Conditions'),
                  Text(
                    " and ",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColor.hintText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  termsCondition(text: "Privacy Policy"),
                ],
              ),
            ),
            SizedBox(height: 350),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: CustomButton(
                text: 'SIGN UP',
                onTap: () {},
                type: ButtonType.secondary,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account?',
                  style: TextStyle(color: AppColor.lightGrey),
                ),
                SizedBox(width: 4),
                InkWell(
                  onTap: () {
                    Get.toNamed(AppRoutes.signIn);
                  },
                  child: Text(
                    'Sign In',
                    style: TextStyle(color: AppColor.green),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
