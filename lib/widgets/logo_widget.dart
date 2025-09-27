import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  final Color color;
  final double fontSize;
  final double imageSize;
  final double imageWidth;

  const LogoWidget({
    super.key,
    this.color = Colors.white,
    this.fontSize = 36,
    this.imageSize = 60,
    this .imageWidth = 38
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Base Row (CH + PLIFE)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'CH',
              style: TextStyle(
                fontFamily: "MochiyPopOne",
                fontSize: fontSize,
                color: color,
                letterSpacing: -2,
              ),
            ),
             SizedBox(width: imageWidth),
            Text(
              'PLIFE',
              style: TextStyle(
                fontFamily: "MochiyPopOne",
                fontSize: fontSize,
                color: color,
                letterSpacing: -2,
              ),
            ),
          ],
        ),

        // Chicken leg positioned on top
        Transform.translate(
          offset: const Offset(-24, 12),
          child: SizedBox(
            height: imageSize,
            child: Image.asset(
              'assets/images/chicken-leg.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
