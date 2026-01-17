import 'package:get/get.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';

import '../../../../data/Splash/splash_service.dart';


class SplashScreenController extends GetxController {
  final SplashScreenService _service = SplashScreenService();

  @override
  void onReady() {
    super.onReady();

    // Ensures context is available and stable
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkVersionAndNavigate(Get.context!);
    });
  }


  void initializeNotifications() {
    // Initialize notification services
    // notificationService.requestNotificationPermission();
    // notificationService.getDeviceToken();
    // notificationService.firebaseInit(Get.context!);
    // notificationService.setupInteractMessage(Get.context!);
  }

  // Method to check version and navigate accordingly
  Future<void> checkVersionAndNavigate(BuildContext context) async {
    try {
      bool shouldUpdate = await _service.checkVersion();
      if (shouldUpdate) {
        _showUpdateDialog(context);
      } else {
        _checkLoginStatus();
      }
    } catch (e) {
      print("Error: $e");
      _checkLoginStatus();
    }
  }

  // Show the update dialog
  void _showUpdateDialog(BuildContext context) {
    QuickAlert.show(
        animType: QuickAlertAnimType.scale,
        context: context,
        disableBackBtn: true,
        type: QuickAlertType
            .warning, // You can customize the type (info, success, etc.)
        title: 'Update Required',
        text:
        'A new version of the app is available. Please update to the latest version.',
        barrierDismissible: false, // Prevent dismissing by tapping outside
        confirmBtnText: 'Proceed to update',
        onConfirmBtnTap: () async {
          //   final String playStoreUrl =
          //       'https://play.google.com/store/apps/details?id=com.yourapp.name';
          //   final String appStoreUrl =
          //       'https://apps.apple.com/app/id1234567890'; // Replace with your App Store link
          //
          //   final String url = Platform.isAndroid ? playStoreUrl : appStoreUrl;
          //
          //   try {
          //     final Uri uri = Uri.parse(url);
          //     if (await canLaunchUrl(uri)) {
          //       await launchUrl(uri, mode: LaunchMode.externalApplication);
          //     } else {
          //       throw 'Could not launch $url';
          //     }
          //   } catch (e) {
          //     print('Error launching store: $e');
          //   }
          //
          //   // Optional: Exit the app after redirect
          //   SystemNavigator.pop();
        }
    );
  }

  // Check login status
  Future<void> _checkLoginStatus() async {
    print("Checking login status...");

    final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

    String? userId = await _secureStorage.read(key: 'user_id');
    String? userTypeId = await _secureStorage.read(key: 'user_type_id');

    print('User ID: $userId');
    print('User Type ID: $userTypeId');
    Future.delayed(const Duration(seconds: 3), () {
      if (userId != null && userId.trim().isNotEmpty &&
          userTypeId != null && userTypeId.trim().isNotEmpty) {
        // Valid employee login
        print("Navigating to dashboard");
        // Navigate based on user type
        if (userTypeId == '1') {
          Get.offNamed('/dashboard'); // Employee or admin
        } else if (userTypeId == '2') {
          Get.offNamed('/parent-dashboard'); // Parent
        } else {
          // Fallback if unknown user type
          Get.offNamed('/login-screen');
        }
      } else {
        // No employee name stored — force login
        print("Navigating to login");
        Get.offNamed('/login-screen');
      }
    });
  }


}
