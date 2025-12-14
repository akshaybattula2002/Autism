import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../Parents/parentMessageCenter/controllers/parent_message_center_controller.dart';


class ParentMessageCenterView extends GetView<ParentMessageCenterController> {
  const ParentMessageCenterView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ParentMessageCenterView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ParentMessageCenterView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
