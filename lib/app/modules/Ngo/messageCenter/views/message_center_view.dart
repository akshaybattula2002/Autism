import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../controllers/message_center_controller.dart';

class MessageCenterView extends GetView<MessageCenterController> {
  const MessageCenterView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const CustomDrawer(),
      appBar: const CustomAppBar(
        title: 'Message Center',
      ),
      body: const Center(
        child: Text(
          'MessageView is working',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.darkBlue,
          ),
        ),
      ),
    );
  }
}
