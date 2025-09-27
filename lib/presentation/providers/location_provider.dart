import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class LocationProvider extends ChangeNotifier {
  bool _hasPermission = false;
  Position? _position;

  bool get hasPermission => _hasPermission;
  Position? get position => _position;

  Future<void> initFlow() async {
    // Request location permission
    // var status = await Permission.location.request();
    var status = await Permission.locationWhenInUse.request();


    if (status.isGranted) {
      _hasPermission = true;

      // Get current location
      _position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (kDebugMode) {
        print("User location: ${_position?.latitude}, ${_position?.longitude}");
      }

      // Navigate to home screen
      Get.offNamed('/home');
    } else if (status.isDenied) {
      _hasPermission = false;
      Get.snackbar("Permission", "Location permission denied",
          snackPosition: SnackPosition.BOTTOM);
    } else if (status.isPermanentlyDenied) {
      _hasPermission = false;
      openAppSettings();
    }

    notifyListeners();
  }
}
