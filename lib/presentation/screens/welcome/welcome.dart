import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../widgets/logo_widget.dart';
import '../../providers/location_provider.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Run once after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 4), () {
        // Call your LocationProvider flow after 7 seconds
        context.read<LocationProvider>().initFlow();
      });
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF62316),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Center(
                child: LogoWidget(),
              ),
            ),

            // Circular Progress Indicator
            const SizedBox(
              height: 35,
              width: 35,
              child: CircularProgressIndicator(
                strokeCap: StrokeCap.round,
                color: Colors.white54,
                strokeWidth: 10,
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
