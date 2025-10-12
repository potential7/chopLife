import 'package:chop_life/core/colors.dart';
import 'package:chop_life/presentation/providers/password_validator_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../presentation/providers/obscure_provider.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<ObscureProvider, PasswordValidatorProvider>(
      builder: (context, obscureProvider, passwordProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(width: 1, color: const Color(0xFFBCBCBC)),
              ),
              child: Focus(
                onFocusChange: (hasFocus) {
                  if (isPassword) passwordProvider.setFocus(hasFocus);
                },
                child: TextField(
                  controller: controller,
                  obscureText: obscureProvider.obscure ? isPassword : false,
                  keyboardType: keyboardType,
                  onChanged: (value) {
                    if (isPassword) passwordProvider.updatePassword(value);
                    onChanged?.call(value);
                  },
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    suffixIcon: isPassword
                        ? IconButton(
                      onPressed: obscureProvider.toggleObscure,
                      icon: Icon(
                        obscureProvider.obscure
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    )
                        : null,
                    hintText: hintText,
                    hintStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: AppColor.hintText,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),
              ),
            ),

            // 🧩 Password Validation Feedback
            if (isPassword && passwordProvider.isFieldFocused) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: AppColor.lightSuccessGreen,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your password must contain:', style: TextStyle(
                        fontWeight: FontWeight.w500
                      ),),
                      SizedBox(height: 10,),
                      _buildValidationItem(
                        "At least 8 characters",
                        passwordProvider.hasMinLength,
                      ),
                      SizedBox(height: 4,),
                      _buildValidationItem(
                        "A uppercase letter (A)" ,
                        passwordProvider.hasUppercase,
                      ),
                      SizedBox(height: 4,),
                      _buildValidationItem(
                        "A lowercase letter (a)" ,
                        passwordProvider.hasLowercase,
                      ),
                      SizedBox(height: 4,),
                      _buildValidationItem(
                        "Contains a number",
                        passwordProvider.hasNumber,
                      ),
                      SizedBox(height: 4,),
                      _buildValidationItem(
                        "Contains special character",
                        passwordProvider.hasSpecialChar,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  // Helper widget for validation rows
  Widget _buildValidationItem(String label, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check : Icons.cancel_outlined,
          color: isValid ? Colors.green : Colors.red,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
