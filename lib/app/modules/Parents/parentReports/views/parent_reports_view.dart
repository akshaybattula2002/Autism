import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/parent_reports_controller.dart';


class ParentReportsView extends GetView<ParentReportsController> {
  const ParentReportsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ParentReportsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ParentReportsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
