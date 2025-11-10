import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:autism/app/constants/appColors.dart';
import '../controllers/parent_details_controller.dart';

class ParentDetailsView extends StatelessWidget {
  const ParentDetailsView({super.key});

  InputDecoration inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightBlue, width: 1.5),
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
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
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
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParentDetailsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Parent Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField("Name", controller.nameController, icon: Icons.person),
            _buildTextField("Gender", controller.genderController, icon: Icons.wc),
            _buildTextField("Profession", controller.professionController, icon: Icons.work),
            _buildTextField("Address", controller.addressController, icon: Icons.home, maxLines: 3),
            _buildTextField("State", controller.stateController, icon: Icons.map),
            _buildTextField("City", controller.cityController, icon: Icons.location_city),
            _buildTextField("Pincode", controller.pinController,
                icon: Icons.pin_drop, keyboardType: TextInputType.number),

            // ✅ Email field with Verify button
            _buildEditableVerifyField(
              label: "Email",
              controller: controller.emailController,
              icon: Icons.email,
              onVerify: (email) {
                // Dummy verify action
                Get.snackbar("Verification", "Verification email sent to $email",
                    backgroundColor: Colors.green.shade100);
              },
            ),

            // ✅ Phone field with Verify button
            _buildEditableVerifyField(
              label: "Phone",
              controller: controller.phoneController,
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
              onVerify: (phone) {
                // Dummy verify action
                Get.snackbar("Verification", "OTP sent to $phone",
                    backgroundColor: Colors.blue.shade100);
              },
            ),

            const SizedBox(height: 30),

            // ✅ Submit button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Dummy submit action
                  Get.snackbar("Submitted", "Parent details submitted successfully",
                      backgroundColor: Colors.green.shade100);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
