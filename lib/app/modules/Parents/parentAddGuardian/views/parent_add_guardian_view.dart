import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/parent_add_guardian_controller.dart';

class ParentAddGuardianView extends GetView<ParentAddGuardianController> {
  const ParentAddGuardianView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller;

    InputDecoration inputDecoration(String hint, {IconData? icon}) => InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 0.8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 0.8),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightBlue, width: 1),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: ctrl.guardianData.isEmpty ? "Add New Guardian" : "Edit Guardian",
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: ctrl.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildField(ctrl.parentNameController, "Guardian Name",
                    icon: Icons.person_outline,
                    validatorMsg: "Enter guardian name",
                    decorationBuilder: inputDecoration),

                Obx(() => _buildField(
                  ctrl.emailController,
                  "Email",
                  icon: Icons.email_outlined,
                  validatorMsg: "Enter valid email",
                  decorationBuilder: inputDecoration,
                  suffix: !ctrl.isEmailVerified.value
                      ? TextButton(
                    onPressed: ctrl.verifyEmail,
                    child: const Text("Verify"),
                  )
                      : const Icon(Icons.check_circle, color: Colors.green),
                )),

                Obx(() => _buildField(
                  ctrl.phoneController,
                  "Phone Number",
                  icon: Icons.phone_outlined,
                  validatorMsg: "Enter valid phone number",
                  keyboardType: TextInputType.phone,
                  decorationBuilder: inputDecoration,
                  suffix: !ctrl.isMobileVerified.value
                      ? TextButton(
                    onPressed: ctrl.verifyMobile,
                    child: const Text("Verify"),
                  )
                      : const Icon(Icons.check_circle, color: Colors.green),
                )),

                _buildField(ctrl.addressController, "Address",
                    icon: Icons.home_outlined,
                    maxLines: 3,
                    validatorMsg: "Enter address",
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.cityController, "City",
                    icon: Icons.location_city_outlined,
                    validatorMsg: "Enter city",
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.stateController, "State",
                    icon: Icons.map_outlined,
                    validatorMsg: "Enter state",
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.countryController, "Country",
                    icon: Icons.flag_outlined,
                    validatorMsg: "Enter country",
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.pinController, "PIN",
                    icon: Icons.pin_drop_outlined,
                    validatorMsg: "Enter pin code",
                    keyboardType: TextInputType.number,
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.genderController, "Gender",
                    icon: Icons.person_outline,
                    validatorMsg: "Enter gender",
                    decorationBuilder: inputDecoration),
                _buildField(ctrl.professionController, "Profession",
                    icon: Icons.work_outline,
                    validatorMsg: "Enter profession",
                    decorationBuilder: inputDecoration),

                // ---------------- Aadhar Upload ----------------
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Obx(() {
                        return GestureDetector(
                          onTap: ctrl.pickAadharImage,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              border: Border.all(color: Colors.grey.shade200, width: 0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.upload_file, color: AppColors.lightBlue),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    ctrl.selectedAadhar.value == null
                                        ? "Upload Aadhar Card"
                                        : "Change Aadhar",
                                    style: TextStyle(
                                        color: ctrl.selectedAadhar.value == null
                                            ? Colors.grey
                                            : Colors.black87),
                                  ),
                                ),
                                if (ctrl.selectedAadhar.value != null)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.file(
                                      ctrl.selectedAadhar.value!,
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                _buildSubmitButton(ctrl),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildField(
      TextEditingController controller,
      String hint, {
        IconData? icon,
        int maxLines = 1,
        TextInputType? keyboardType,
        String? validatorMsg,
        required InputDecoration Function(String, {IconData? icon}) decorationBuilder,
        Widget? suffix,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: (v) => (v == null || v.trim().isEmpty) ? validatorMsg : null,
        decoration: decorationBuilder(hint, icon: icon).copyWith(suffixIcon: suffix),
      ),
    );
  }

  Widget _buildSubmitButton(ParentAddGuardianController ctrl) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: ctrl.submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightBlue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          ctrl.guardianData.isEmpty ? "Add Guardian" : "Update Guardian",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
