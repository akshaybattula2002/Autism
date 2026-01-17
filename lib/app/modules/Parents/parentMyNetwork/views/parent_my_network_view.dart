import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/parent_my_network_controller.dart';

class ParentMyNetworkView extends GetView<ParentMyNetworkController> {
  const ParentMyNetworkView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ParentMyNetworkView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ParentMyNetworkView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
