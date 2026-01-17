import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/parent_add_child_controller.dart';

class ParentAddChildView extends GetView<ParentAddChildController> {
  const ParentAddChildView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller;

    // 🩵 Light border and clean input decoration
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
        title: ctrl.childData.isEmpty ? "Add New Child" : "Edit Child",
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
                _buildField(ctrl.childNameController, "Child Name",
                    icon: Icons.person_outline,
                    validatorMsg: "Enter child's name",
                    decorationBuilder: inputDecoration),

                // Email Field
                // Obx(() => _buildField(
                //   ctrl.emailController,
                //   "Email",
                //   icon: Icons.email_outlined,
                //   validatorMsg: "Enter valid email",
                //   decorationBuilder: inputDecoration,
                //   suffix: !ctrl.isEmailVerified.value
                //       ? TextButton(
                //     onPressed: ctrl.verifyEmail,
                //     child: const Text("Verify"),
                //   )
                //       : const Icon(Icons.check_circle, color: Colors.green),
                // )),
                //
                // // Phone Field
                // Obx(() => _buildField(
                //   ctrl.phoneController,
                //   "Phone Number",
                //   icon: Icons.phone_outlined,
                //   validatorMsg: "Enter valid phone number",
                //   keyboardType: TextInputType.phone,
                //   decorationBuilder: inputDecoration,
                //   suffix: !ctrl.isMobileVerified.value
                //       ? TextButton(
                //     onPressed: ctrl.verifyMobile,
                //     child: const Text("Verify"),
                //   )
                //       : const Icon(Icons.check_circle, color: Colors.green),
                // )),

                _buildField(
                  ctrl.dobController,
                  "Date of Birth",
                  icon: Icons.cake_outlined,
                  validatorMsg: "Enter date of birth",
                  decorationBuilder: inputDecoration,
                  readOnly: true, // Make it read-only
                  onTap: () => ctrl.selectDOB(context), // Entire field tappable
                ),


                _buildField(ctrl.genderController, "Gender",
                    icon: Icons.person_outline,
                    validatorMsg: "Enter gender",
                    decorationBuilder: inputDecoration),

                _buildField(ctrl.gradeController, "Grade / Class",
                    icon: Icons.grade_outlined,
                    validatorMsg: "Enter grade",
                    decorationBuilder: inputDecoration),

                _buildField(ctrl.schoolController, "School Name",
                    icon: Icons.school_outlined,
                    validatorMsg: "Enter school name",
                    decorationBuilder: inputDecoration),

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
        bool readOnly = false,
        VoidCallback? onTap, // <-- add onTap
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        readOnly: readOnly,
        validator: (v) => (v == null || v.trim().isEmpty) ? validatorMsg : null,
        decoration: decorationBuilder(hint, icon: icon).copyWith(suffixIcon: suffix),
        onTap: onTap,
      ),
    );
  }


  Widget _buildSubmitButton(ParentAddChildController ctrl) {
    return Obx(() => SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: ctrl.isLoading.value ? null : ctrl.submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightBlue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: ctrl.isLoading.value
            ? const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        )
            : Text(
          ctrl.childData.isNotEmpty ? "Update Child" : "Add Child",
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    ));
  }
}
