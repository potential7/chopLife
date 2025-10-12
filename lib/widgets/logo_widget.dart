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

class LogoWidget2 extends StatelessWidget {
  final Color color;
  final double fontSize;
  final double imageSize;
  final double imageWidth;

  const LogoWidget2({
    super.key,
    this.color = Colors.white,
    this.fontSize = 30,
    this.imageSize = 45,
    this .imageWidth = 30
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        // Base Row (CH + PLIFE)

        Column(
          children: [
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
                  'P',
                  style: TextStyle(
                    fontFamily: "MochiyPopOne",
                    fontSize: fontSize,
                    color: color,
                    letterSpacing: -2,
                  ),
                ),
              ],
            ),
            Text(
              'LIFE',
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
          offset: const Offset(-10, 8),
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
