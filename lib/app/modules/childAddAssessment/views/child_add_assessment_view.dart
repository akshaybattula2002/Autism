import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/child_add_assessment_controller.dart';

class ChildAddAssessmentView extends GetView<ChildAddAssessmentController> {
  const ChildAddAssessmentView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ChildAddAssessmentView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ChildAddAssessmentView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
