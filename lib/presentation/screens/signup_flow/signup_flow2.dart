import 'package:chop_life/presentation/providers/opt_provider.dart';
import 'package:chop_life/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../core/colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/otpinput_field.dart';
import '../../../widgets/progress_indicator.dart';
import '../../providers/step_provider.dart';

class PhoneVerify extends StatelessWidget {
  const PhoneVerify({super.key});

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

      body: ChangeNotifierProvider(
        create: (_) => OtpProvider(),
        child: Consumer<OtpProvider>(
          builder: (context, otpProvider, _) {
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      const Center(
                        child: Text(
                          "Verify your Phone Number",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "We’ve just sent you a 6-digit code.Check your messages \nand enter it here.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColor.lightGrey,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // 🔹 OTP FIELD
                      OtpInputField(
                        onCompleted: (code) {
                          // When OTP is complete, handle next step
                          debugPrint("Entered Code: $code");
                          stepProvider.nextStep();
                        },
                      ),

                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  color: AppColor.green,
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(bottom: 3),
                                    child: Text(
                                      '!',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Didn\'t get OTP?',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Resend OTP',
                              style: TextStyle(color: AppColor.green),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 350),

                      CustomButton(text: 'Next', onTap: () {
                        Get.toNamed(AppRoutes.createProfile);
                      }),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              // borderRadius: BorderRadius.circular(30),
                              color: Colors.white,
                            ),

                            child: Icon(
                              Icons.help,
                              color: AppColor.hintText,
                              size: 20,
                            ),
                          ),
                          SizedBox(width: 2),
                          Text(
                            'Need Help?',
                            style: TextStyle(
                              color: AppColor.hintText,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 5,),
                          InkWell(
                            onTap: () {

                            },
                            child: Text(
                              'Click Here',
                              style: TextStyle(
                                color: AppColor.green,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
