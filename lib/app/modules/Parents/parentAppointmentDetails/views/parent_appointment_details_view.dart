import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/parent_appointment_details_controller.dart';

class ParentAppointmentDetailsView
    extends GetView<ParentAppointmentDetailsController> {
  const ParentAppointmentDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ParentAppointmentDetailsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ParentAppointmentDetailsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
