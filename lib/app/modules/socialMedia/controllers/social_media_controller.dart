import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SocialMediaController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Verification flags
  RxBool isInstagramVerified = false.obs;
  RxBool isFacebookVerified = false.obs;
  RxBool isLinkedinVerified = false.obs;
  RxBool isTwitterVerified = false.obs;

}
