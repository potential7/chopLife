import 'package:flutter/material.dart';

class StepCircle extends StatelessWidget {
  final int step; // Current step (1–3)

  const StepCircle({super.key, required this.step});

  @override
  Widget build(BuildContext context) {
    double progress = step / 3; // progress (0.33, 0.66, 1.0)

    return SizedBox(
      height: 100,
      width: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Circle
          CircularProgressIndicator(
            value: progress, // progress based on step
            strokeWidth: 4,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          ),
          // Number in the center
          Transform.scale(
            scale: 0.7,
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  "$step",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -2,
                  ),
                ),
                Text(
                  '/3',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8A8A8A),
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
