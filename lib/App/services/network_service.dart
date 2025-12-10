
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();

  void _updateConnectionStatus(List<ConnectivityResult> connectivityResult) {
    if (connectivityResult.contains(ConnectivityResult.none)) {
      if (!Get.isSnackbarOpen) {
        Future.delayed(Duration.zero, () {
          if (Get.context != null) { // Ensure context is available
            Get.snackbar(
              "No Network",
              "Kindly check your network connection 😢",
              snackPosition: SnackPosition.BOTTOM,
              // padding: EdgeInsets.fromLTRB(5,2,2,2,),
              borderWidth: double.infinity,
              snackStyle: SnackStyle.GROUNDED,
              maxWidth: double.infinity,
              backgroundColor: Colors.redAccent,
              colorText: Colors.white,
              duration: Duration(days: 1), // Persistent duration
              isDismissible: false, // Prevent manual dismiss
              
              icon: const Icon(Icons.wifi_off, color: Colors.white),
              animationDuration: Duration(seconds: 4),
              reverseAnimationCurve: Curves.easeOut,
              margin: EdgeInsets.zero,
            );
          }
        });
      }
    } else {
      if (Get.isSnackbarOpen) {
        Get.closeAllSnackbars(); // Close snackbar when network is back
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      _updateConnectionStatus(results);
    });
  }
}