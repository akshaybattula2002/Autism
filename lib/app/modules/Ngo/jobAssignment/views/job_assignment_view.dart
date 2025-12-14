import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../controllers/job_assignment_controller.dart';



class JobAssignmentView extends GetView<JobAssignmentController> {
  const JobAssignmentView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const CustomDrawer(),
      appBar: const CustomAppBar(
        title: 'Job Assignment',
      ),
      body: const Center(
        child: Text(
          'JobAssignmentView is working',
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
