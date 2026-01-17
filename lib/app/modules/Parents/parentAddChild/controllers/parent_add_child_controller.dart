import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/Child/childSave_service.dart';

class ParentAddChildController extends GetxController {
  // ----------------- Form Key -----------------
  final formKey = GlobalKey<FormState>();

  // ----------------- Text Controllers -----------------
  final childNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  final pinController = TextEditingController();
  final genderController = TextEditingController();
  final dobController = TextEditingController();
  final gradeController = TextEditingController();
  final schoolController = TextEditingController();

  // ----------------- Reactive Variables -----------------
  var isEmailVerified = false.obs;
  var isMobileVerified = false.obs;
  var isLoading = false.obs;
  var childData = <String, dynamic>{}.obs;

  final ChildSaveService _saveService = ChildSaveService();

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args['childData'] != null) {
      childData.value = Map<String, dynamic>.from(args['childData']);
      _populateFields(childData);
    }
  }

  void _populateFields(RxMap data) {
    childNameController.text = data['child_name'] ?? "";
    emailController.text = data['email'] ?? "";
    phoneController.text = data['phone'] ?? "";
    addressController.text = data['address'] ?? "";
    cityController.text = data['city'] ?? "";
    stateController.text = data['state'] ?? "";
    countryController.text = data['country'] ?? "";
    pinController.text = data['pin'] ?? "";
    genderController.text = data['gender'] ?? "";
    dobController.text = data['dob'] ?? "";
    gradeController.text = data['grade'] ?? "";
    schoolController.text = data['school'] ?? "";

    isEmailVerified.value = true;
    isMobileVerified.value = true;
  }

  // ----------------- Date Picker -----------------
  Future<void> selectDOB(BuildContext context) async {
    DateTime initialDate = DateTime.tryParse(dobController.text) ?? DateTime(2010);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dobController.text = picked.toIso8601String().split('T')[0]; // yyyy-MM-dd
    }
  }

  // ----------------- Form Submit -----------------
  Future<void> submitForm() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        "Error",
        "Please fill all fields correctly",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      final formData = {
        "name": childNameController.text,
        "email": emailController.text,
        "phone": phoneController.text,
        "address": addressController.text,
        "city": cityController.text,
        "state": stateController.text,
        "country": countryController.text,
        "pincode": pinController.text,
        "gender": genderController.text,
        "dob": dobController.text,
        "grade_class": gradeController.text,
        "school": schoolController.text,
      };

      bool success = await _saveService.saveChild(formData);

      if (success) {
        Get.back(); // return to previous page

        Get.snackbar(
          "Success",
          childData.isNotEmpty ? "Child updated successfully!" : "Child added successfully!",
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    childNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    pinController.dispose();
    genderController.dispose();
    dobController.dispose();
    gradeController.dispose();
    schoolController.dispose();
    super.onClose();
  }
}
 