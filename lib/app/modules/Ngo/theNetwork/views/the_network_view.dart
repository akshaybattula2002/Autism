import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../controllers/the_network_controller.dart';

class TheNetworkView extends GetView<TheNetworkController> {
  const TheNetworkView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const CustomDrawer(),
      appBar: const CustomAppBar(
        title: 'The Network',
      ),
      body: const Center(
        child: Text(
          'TheNetworkView is working',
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
