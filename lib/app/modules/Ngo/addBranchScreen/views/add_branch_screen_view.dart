import 'package:autism/app/constants/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/add_branch_screen_controller.dart';

class AddBranchScreenView extends GetView<AddBranchScreenController> {
  const AddBranchScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller;

    inputDecoration(String hint, {IconData? icon}) => InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade50, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightBlue, width: 1.2),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: ctrl.branchData == null ? 'Add New Branch' : 'Edit Branch',
        showDrawerIcon: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: ctrl.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(ctrl.locationController, "Branch Location",
                  icon: Icons.location_on_outlined,
                  validatorMsg: "Enter branch location",
                  decorationBuilder: inputDecoration),
              _buildTextField(ctrl.websiteController, "Website URL",
                  icon: Icons.language, decorationBuilder: inputDecoration),
              _buildTextField(ctrl.contactPersonController, "Contact Person Name",
                  icon: Icons.person_outline, decorationBuilder: inputDecoration),

              // --- Branch Email with Verify ---
              Obx(() => _buildTextField(
                ctrl.emailController,
                "Branch Email",
                icon: Icons.email_outlined,
                decorationBuilder: inputDecoration,
                readOnly: ctrl.isEmailVerified.value,
                validatorMsg: "Enter a valid email",
                suffix: !ctrl.isEmailVerified.value
                    ? TextButton(
                  onPressed: ctrl.isEmailValid.value ? ctrl.verifyEmail : null,
                  child: const Text("Verify"),
                )
                    : const Icon(Icons.check_circle, color: Colors.green),
              )),

              // --- Branch Mobile with Verify ---
              Obx(() => _buildTextField(
                ctrl.mobileController,
                "Branch Mobile Number",
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                decorationBuilder: inputDecoration,
                readOnly: ctrl.isMobileVerified.value,
                validatorMsg: "Enter a valid mobile number",
                suffix: !ctrl.isMobileVerified.value
                    ? TextButton(
                  onPressed: ctrl.isMobileValid.value ? ctrl.verifyMobile : null,
                  child: const Text("Verify"),
                )
                    : const Icon(Icons.check_circle, color: Colors.green),
              )),

              _buildTextField(ctrl.addressController, "Branch Address",
                  icon: Icons.home_outlined, maxLines: 3, decorationBuilder: inputDecoration),
              _buildTextField(ctrl.selectedCountry, "Country",
                  icon: Icons.flag_outlined, decorationBuilder: inputDecoration),
              const SizedBox(height: 10),
              _buildTextField(ctrl.selectedState, "State",
                  icon: Icons.map_outlined, decorationBuilder: inputDecoration),
              _buildTextField(ctrl.pincodeController, "Pincode",
                  icon: Icons.pin_drop_outlined,
                  keyboardType: TextInputType.number,
                  decorationBuilder: inputDecoration),

              const SizedBox(height: 10),
              _buildLocationRow(ctrl),

              const SizedBox(height: 30),
              _buildSubmitButton(ctrl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hint, {
        IconData? icon,
        int maxLines = 1,
        TextInputType? keyboardType,
        String? validatorMsg,
        required InputDecoration Function(String, {IconData? icon}) decorationBuilder,
        Widget? suffix,
        bool readOnly = false,
      }) {
    final ctrl = Get.find<AddBranchScreenController>();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        readOnly: readOnly,
        validator: (v) {
          if (v == null || v.isEmpty) return validatorMsg;

          if (controller == ctrl.emailController) {
            final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
            if (!emailRegex.hasMatch(v)) return "Enter a valid email";
          }

          if (controller == ctrl.mobileController) {
            final mobileRegex = RegExp(r'^\d{10,15}$');
            if (!mobileRegex.hasMatch(v)) {
              return "Enter a valid mobile number (10–15 digits)";
            }
          }

          return null;
        },
        onChanged: (v) {
          if (controller == ctrl.emailController) {
            ctrl.isEmailValid.value = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(v);
          }
          if (controller == ctrl.mobileController) {
            ctrl.isMobileValid.value = RegExp(r'^\d{10,15}$').hasMatch(v);
          }
        },
        decoration: decorationBuilder(hint, icon: icon).copyWith(suffixIcon: suffix),
      ),
    );
  }

  Widget _buildLocationRow(AddBranchScreenController ctrl) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on_outlined, color: AppColors.lightBlue, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: ctrl.locationFetched.value
                  ? Text(
                ctrl.fetchedLocation.value,
                style: const TextStyle(
                    fontSize: 15, color: Colors.green, fontWeight: FontWeight.w600),
                overflow: TextOverflow.ellipsis,
              )
                  : const Text(
                "Google Location not fetched yet",
                style: TextStyle(
                    fontSize: 14, color: Colors.black54, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(width: 10),
            if (!ctrl.locationFetched.value)
              ElevatedButton.icon(
                onPressed: ctrl.fetchLocation,
                icon: const Icon(Icons.my_location, color: Colors.white, size: 18),
                label: const Text("Fetch",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              )
            else
              const Icon(Icons.check_circle, color: Colors.green)
          ],
        ),
      );
    });
  }

  Widget _buildSubmitButton(AddBranchScreenController ctrl) {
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
          ctrl.branchData == null ? "Add Branch" : "Update Branch",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
