import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/parent_search_screen_controller.dart';

class ParentSearchScreenView extends GetView<ParentSearchScreenController> {
  const ParentSearchScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ParentSearchScreenView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ParentSearchScreenView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
