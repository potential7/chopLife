import 'package:chop_life/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

import '../presentation/providers/phone_provider.dart';

enum ButtonType { primary, secondary }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final ButtonType type;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.type = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    final isPrimary = type == ButtonType.primary;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: isPrimary
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                gradient: LinearGradient(
                  colors: [Color(0xFF90C23B), Color(0xFFBEEB71)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              )
            : BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: AppColor.lightGrey
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isPrimary ? Colors.white : AppColor.lightGreen,
              fontWeight: FontWeight.w600,
              fontSize: isPrimary? 14: 16
            ),
          ),
        ),
      ),
    );
  }
}

Widget socialButton({
  required String text,
  required String imagePath,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50,
      width: 328,
      decoration: BoxDecoration(
        color: Color(0xFFF4F4F4),
        borderRadius: BorderRadius.all(Radius.circular(15)),
        border: Border.all(width: 1, color: Color(0xFFBCBCBC)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 24),
            SizedBox(width: 10),
            Text(text),
          ],
        ),
      ),
    ),
  );
}


Widget termsCondition({
  required String text,
}){
 return Text(text, style: TextStyle(
   color: AppColor.green,
   fontWeight: FontWeight.w500,
   fontSize: 12,
   decoration: TextDecoration.underline,
   decorationColor: AppColor.green

 ),);
}


class IntlCustomTextField extends StatelessWidget {
  final String text;

  const IntlCustomTextField({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final phoneProvider = Provider.of<PhoneProvider>(context);

    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: const BorderRadius.all(Radius.circular(15)),
        border: Border.all(width: 1, color: const Color(0xFFBCBCBC)),
      ),
      child: IntlPhoneField(
        keyboardType: TextInputType.number,
        style: const TextStyle(
          // ✅ Make input text bold
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: Colors.black,
        ),
        dropdownTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        showDropdownIcon: false,
        disableLengthCheck: true,
        flagsButtonMargin: const EdgeInsets.only(left: 15),
        decoration: InputDecoration(
          hintText: text,
          hintStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: AppColor.hintText,
          ),
          counterText: "",
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 10,
          ),
          isDense: true,
        ),
        textAlignVertical: TextAlignVertical.center,
        initialCountryCode: 'NG',
        // Default 🇳🇬
        onChanged: (phone) {
          if (phone.number.length <= 10) {
            phoneProvider.setCountryCode(phone.countryCode);
            phoneProvider.setPhoneNumber(phone.number);
          }
        },
        onCountryChanged: (country) {
          phoneProvider.setCountryCode("+${country.dialCode}");
        },
      ),
    );
  }
}
