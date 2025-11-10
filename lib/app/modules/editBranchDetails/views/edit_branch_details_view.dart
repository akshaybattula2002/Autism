import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/edit_branch_details_controller.dart';

class EditBranchDetailsView extends GetView<EditBranchDetailsController> {
  const EditBranchDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(EditBranchDetailsController());

    // Reuse the same Input Decoration as Add Branch
    inputDecoration(String hint, {IconData? icon}) => InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: Colors.blueAccent) : null,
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
        borderSide: const BorderSide(color: Colors.blueAccent, width: 1.2),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: 'Edit Branch',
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
              _buildTextField(ctrl.emailController, "Branch Email",
                  icon: Icons.email_outlined, decorationBuilder: inputDecoration),
              _buildTextField(ctrl.mobileController, "Branch Mobile Number",
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  decorationBuilder: inputDecoration),
              _buildTextField(ctrl.addressController, "Branch Address",
                  icon: Icons.home_outlined, maxLines: 3, decorationBuilder: inputDecoration),
              // const SizedBox(height: 10),
              _buildDropdown(ctrl.selectedCountry, ctrl.countries, "Select Country", inputDecoration),
              const SizedBox(height: 10),
              _buildDropdown(ctrl.selectedState, ctrl.states, "Select State", inputDecoration),
              const SizedBox(height: 10),
              _buildTextField(ctrl.pincodeController, "Pincode",
                  icon: Icons.pin_drop_outlined,
                  keyboardType: TextInputType.number,
                  decorationBuilder: inputDecoration),
              // const SizedBox(height: 16),
              _buildLocationRow(ctrl),
              const SizedBox(height: 10),
              const Divider(height: 20),
              const SizedBox(height: 10),
              const Text(
                "Social Channels",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.blueAccent),
              ),
              const SizedBox(height: 16),
              _buildSocialVerifyRow(ctrl, FontAwesomeIcons.instagram, "Instagram",
                  Colors.pinkAccent, ctrl.isInstagramVerified),
              const SizedBox(height: 12),
              _buildSocialVerifyRow(ctrl, FontAwesomeIcons.facebook, "Facebook",
                  Colors.blueAccent, ctrl.isFacebookVerified),
              const SizedBox(height: 12),
              _buildSocialVerifyRow(ctrl, FontAwesomeIcons.linkedin, "LinkedIn",
                  Colors.indigo, ctrl.isLinkedinVerified),
              const SizedBox(height: 12),
              _buildSocialVerifyRow(ctrl, FontAwesomeIcons.xTwitter, "Twitter",
                  Colors.black87, ctrl.isTwitterVerified),
              const SizedBox(height: 30),
              _buildSubmitButton(ctrl, "Update Branch Details"),
            ],
          ),
        ),
      ),
    );
  }

  // --- Input Fields ---
  Widget _buildTextField(
      TextEditingController controller,
      String hint, {
        IconData? icon,
        int maxLines = 1,
        TextInputType? keyboardType,
        String? validatorMsg,
        required InputDecoration Function(String, {IconData? icon}) decorationBuilder,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validatorMsg != null ? (v) => v!.isEmpty ? validatorMsg : null : null,
        decoration: decorationBuilder(hint, icon: icon),
      ),
    );
  }

  // --- Dropdowns ---
  Widget _buildDropdown(
      RxString selectedValue,
      List<String> items,
      String hint,
      InputDecoration Function(String, {IconData? icon}) decorationBuilder) {
    return Obx(() => DropdownButtonFormField<String>(
      value: selectedValue.value.isEmpty ? null : selectedValue.value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (v) => selectedValue.value = v!,
      decoration: decorationBuilder(hint, icon: Icons.flag_outlined),
    ));
  }

  // --- Google Location Button / Status Row ---
  Widget _buildLocationRow(EditBranchDetailsController ctrl) {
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
            const Icon(Icons.location_on_outlined, color: Colors.blueAccent, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: ctrl.locationFetched.value
                  ? Text(
                ctrl.fetchedLocation.value,
                style: const TextStyle(fontSize: 15, color: Colors.green, fontWeight: FontWeight.w600),
                overflow: TextOverflow.ellipsis,
              )
                  : const Text(
                "Google Location not fetched yet",
                style: TextStyle(fontSize: 14, color: Colors.black54, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(width: 10),
            if (!ctrl.locationFetched.value)
              ElevatedButton.icon(
                onPressed: ctrl.fetchLocation,
                icon: const Icon(Icons.my_location, color: Colors.white, size: 18),
                label: const Text("Fetch", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              )
            else
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
          ],
        ),
      );
    });
  }

  // --- Social Media Rows ---
  Widget _buildSocialVerifyRow(EditBranchDetailsController ctrl, IconData icon,
      String name, Color color, RxBool verifiedFlag) {
    return Obx(() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
          const SizedBox(width: 10),
          verifiedFlag.value
              ? Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green, size: 20),
              SizedBox(width: 4),
              Text("Verified", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
            ],
          )
              : ElevatedButton(
            onPressed: () {
              verifiedFlag.value = true;
              Get.snackbar("Verification", "$name account verified successfully!",
                  backgroundColor: Colors.green.shade600, colorText: Colors.white);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text("Verify", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    ));
  }

  // --- Submit Button ---
  Widget _buildSubmitButton(EditBranchDetailsController ctrl, String text) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF00B4DB), Color(0xFF0083B0)]),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.blueAccent.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: ElevatedButton(
        onPressed: ctrl.submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
