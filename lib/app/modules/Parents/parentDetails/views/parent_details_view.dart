import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:autism/app/constants/appColors.dart';
import '../controllers/parent_details_controller.dart';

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
        int maxLines = 1,
        bool isOptional = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label${isOptional ? ' (Optional)' : ''}",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            decoration: inputDecoration(label, icon: icon),
            validator: (value) {
              // Validate Pincode (must be 6 digits)
              if (label == "Pincode") {
                if (value == null || value.isEmpty) {
                  return '$label is required';
                }
                if (value.length != 6) {
                  return 'Pincode must be 6 digits';
                }
                if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                  return 'Pincode must be a number';
                }
              }
              // Validate Phone Number (must be 10 digits)
              if (label == "Phone" || label == "Phone Number") {
                if (value == null || value.isEmpty) {
                  return '$label is required';
                }
                if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
                  return 'Phone number must be between 10 to 15 digits';
                }
              }

              // General check for required fields
              if (!isOptional && (value == null || value.isEmpty)) {
                return '$label is required';
              }

              return null; // No error
            },
          ),
        ],
      ),
    );
  }



  Widget _buildEditableVerifyField({
    required String label,
    required TextEditingController controller,
    required Future<void> Function() onVerify,
    required RxBool isLoading,
    required RxBool isVerified, // <-- use this for read-only
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(width: 8),
              Obx(() => isVerified.value
                  ? const Text("✅", style: TextStyle(fontSize: 16, color: Colors.green))
                  : const SizedBox.shrink()),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Obx(
                      () => TextFormField(
                    controller: controller,
                    keyboardType: keyboardType,
                    enabled: !isLoading.value && !isVerified.value, // <-- disable if verified
                    decoration: inputDecoration(label, icon: icon),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '$label is required';
                      }
                      return null;
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Obx(() {
                // Hide "Verify" button if already verified
                if (isVerified.value) return const SizedBox.shrink();
                return ElevatedButton(
                  onPressed: isLoading.value ? null : onVerify,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightBlue,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: isLoading.value
                      ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text("Verify", style: TextStyle(fontSize: 13, color: Colors.white)),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderDropdown(ParentDetailsController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Gender",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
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
            onChanged: (value) {
              controller.selectedGender.value = value ?? "";
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade50,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                BorderSide(color: Colors.grey.shade200, width: 0.8),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                BorderSide(color: Colors.grey.shade200, width: 0.8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                const BorderSide(color: AppColors.lightBlue, width: 1),
              ),
            ),

            // 🔥 Add validator here
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Gender is required";
              }
              return null;
            },
          )),
        ],
      ),
    );
  }


  Widget _buildImagePicker(ParentDetailsController controller) {
    return Obx(() {
      String displayText = "Upload Aadhar";
      if (controller.selectedImage.value != null) {
        // Only show the file name, not the image preview
        displayText = controller.selectedImage.value!.path.split('/').last;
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
              const Icon(Icons.upload_file, color: AppColors.lightBlue, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  displayText,
                  style: TextStyle(
                    fontSize: 14,
                    color: controller.selectedImage.value == null
                        ? Colors.grey
                        : Colors.black87,
                  ),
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
              _buildGenderDropdown(controller),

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
                onVerify: controller.verifyEmail,
                icon: Icons.email,
                isLoading: controller.isEmailLoading,
                isVerified: controller.isEmailVerified, // drives read-only & verified mark
              ),

              _buildEditableVerifyField(
                label: "Phone",
                controller: controller.phoneController,
                onVerify: controller.verifyPhone,
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                isLoading: controller.isPhoneLoading,
                isVerified: controller.isPhoneVerified, // drives read-only & verified mark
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
                        : () {
                      // Validate the form before submitting
                      if (controller.formKey.currentState?.validate() ?? false) {
                        controller.submitForm();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                        : const Text("Submit", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
