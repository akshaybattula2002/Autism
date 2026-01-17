import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:autism/app/constants/appColors.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late final EditProfileController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(EditProfileController());
  }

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

  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        IconData? icon,
        bool enabled = true,
        int maxLines = 1,
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          enabled: enabled,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: inputDecoration(label, icon: icon),
          validator: (value) {
            if ((value == null || value.isEmpty) && enabled) {
              return "$label cannot be empty";
            }
            return null;
          },
        )
      ]),
    );
  }

  Widget _buildGenderDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Gender", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Obx(() => DropdownButtonFormField<String>(
            value: controller.selectedGender.value.isEmpty
                ? null
                : controller.selectedGender.value,
            items: const [
              DropdownMenuItem(value: "Male", child: Text("Male")),
              DropdownMenuItem(value: "Female", child: Text("Female")),
              DropdownMenuItem(value: "Other", child: Text("Other")),
            ],
            onChanged: (value) => controller.selectedGender.value = value ?? "",
            decoration: inputDecoration("Gender"),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please select gender";
              }
              return null;
            },
          )),
        ],
      ),
    );
  }

  Widget _buildImagePicker() {
    return Obx(() {
      String displayText = "Upload Aadhar";
      if (controller.selectedImage.value != null) {
        displayText = controller.selectedImage.value!.path.split('/').last;
      } else if (controller.existingAadharName.value.isNotEmpty) {
        displayText = controller.existingAadharName.value;
      }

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
              const Icon(Icons.upload_file, color: AppColors.lightBlue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  displayText,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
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
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField("Name", controller.nameController, icon: Icons.person),
              _buildGenderDropdown(),
              _buildTextField("Profession", controller.professionController, icon: Icons.work),
              _buildTextField("Address", controller.addressController, icon: Icons.home, maxLines: 3),
              _buildTextField("State", controller.stateController, icon: Icons.map),
              _buildTextField("City", controller.cityController, icon: Icons.location_city),
              _buildTextField("Pincode", controller.pinController, icon: Icons.pin_drop, keyboardType: TextInputType.number),
              _buildTextField("Email", controller.emailController, icon: Icons.email, enabled: false),
              _buildTextField("Phone", controller.phoneController, icon: Icons.phone, enabled: false, keyboardType: TextInputType.phone),
              const SizedBox(height: 10),
              const Text("Upload Aadhar (Optional)", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              _buildImagePicker(),
              const SizedBox(height: 30),
              Obx(() {
                return SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.updateProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 16)),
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
