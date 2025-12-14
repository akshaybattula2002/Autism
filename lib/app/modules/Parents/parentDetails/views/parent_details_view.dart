import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:autism/app/constants/appColors.dart';
import '../controllers/parent_details_controller.dart';
import 'dart:io';

class ParentDetailsView extends StatefulWidget {
  const ParentDetailsView({super.key});

  @override
  State<ParentDetailsView> createState() => _ParentDetailsViewState();
}

class _ParentDetailsViewState extends State<ParentDetailsView> {
  InputDecoration inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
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
      hintText: hint,
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {IconData? icon,
        TextInputType keyboardType = TextInputType.text,
        int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: inputDecoration(label, icon: icon),
        )
      ]),
    );
  }

  Widget _buildEditableVerifyField({
    required String label,
    required TextEditingController controller,
    required Function(String) onVerify,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  decoration: inputDecoration(label, icon: icon),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => onVerify(controller.text),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text("Verify",
                    style: TextStyle(fontSize: 13, color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImagePicker(ParentDetailsController controller) {
    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            border: Border.all(color: Colors.grey.shade200, width: 0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.upload_file,
                  color: AppColors.lightBlue, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  controller.selectedImage.value == null
                      ? "Upload Aadhar (Optional)"
                      : "Change Aadhar",
                  style: TextStyle(
                    fontSize: 14,
                    color: controller.selectedImage.value == null
                        ? Colors.grey
                        : Colors.black87,
                  ),
                ),
              ),
              if (controller.selectedImage.value != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.file(
                    controller.selectedImage.value!,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParentDetailsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Parent Details",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField("Name", controller.nameController,
                  icon: Icons.person),
              _buildTextField("Gender", controller.genderController,
                  icon: Icons.wc),
              _buildTextField("Profession", controller.professionController,
                  icon: Icons.work),
              _buildTextField("Address", controller.addressController,
                  icon: Icons.home, maxLines: 3),
              _buildTextField("State", controller.stateController,
                  icon: Icons.map),
              _buildTextField("City", controller.cityController,
                  icon: Icons.location_city),
              _buildTextField("Pincode", controller.pinController,
                  icon: Icons.pin_drop, keyboardType: TextInputType.number),
              _buildEditableVerifyField(
                label: "Email",
                controller: controller.emailController,
                icon: Icons.email,
                onVerify: (email) => controller.verifyEmail(),
              ),
              _buildEditableVerifyField(
                label: "Phone",
                controller: controller.phoneController,
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                onVerify: (phone) => controller.verifyPhone(),
              ),
              const SizedBox(height: 20),
              const Text(
                "Upload Aadhar (Optional)",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              _buildImagePicker(controller),
              const SizedBox(height: 30),
              Obx(() {
                return SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      "Submit",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
