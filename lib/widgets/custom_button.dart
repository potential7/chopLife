import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const CustomButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 327,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          gradient: LinearGradient(
            colors: [Color(0xFF90C23B), Color(0xFFBEEB71)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text( text,
            style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.w600),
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
}){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50,
      width: 328,
      decoration: BoxDecoration(
          color: Color(0xFFF4F4F4),
          borderRadius: BorderRadius.all(Radius.circular(15)),
          border: Border.all(width: 1, color: Color(0xFFBCBCBC),
          )
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 24,),
            SizedBox(width: 10 ,),
            Text(text)
          ],
        ),
      ),
    ),
  );
}
