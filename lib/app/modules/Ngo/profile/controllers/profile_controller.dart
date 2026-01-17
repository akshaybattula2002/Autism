import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ProfileController extends GetxController {
  final storage = const FlutterSecureStorage();
  var hasParentId = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkParentId();
  }

  Future<void> _checkParentId() async {
    final parentId = await storage.read(key: 'parent_id');
    hasParentId.value = parentId != null && parentId.isNotEmpty;
  }
}
