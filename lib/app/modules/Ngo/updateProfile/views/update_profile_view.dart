import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/update_profile_controller.dart';

class UpdateProfileView extends StatefulWidget {
  const UpdateProfileView({super.key});

  @override
  State<UpdateProfileView> createState() => _UpdateProfileViewState();
}

class _UpdateProfileViewState extends State<UpdateProfileView> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdateProfileController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Update Profile Details',
        showDrawerIcon: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDropdown("Organization Type", controller.organizationType,
                  controller.organizationTypeOptions,
                  icon: Icons.apartment),
              _buildTextField("Organization Name", controller.nameController,
                  icon: Icons.business),
              _buildTextField("PAN / TAN", controller.panController,
                  icon: Icons.confirmation_num),
              _buildTextField("GST Number", controller.gstController,
                  icon: Icons.receipt_long),
              // _buildDropdown("Registered As", controller.registeredAs,
              //     controller.registeredAsOptions,
              //     icon: Icons.account_balance),
              _buildTextField("No. of Employees", controller.employeesController,
                  keyboardType: TextInputType.number, icon: Icons.people),
              _buildTextField("No. of Branches", controller.branchesController,
                  keyboardType: TextInputType.number, icon: Icons.location_city),
              _buildTextField("Address", controller.addressController,
                  maxLines: 3, icon: Icons.home_outlined),
              _buildTextField("PIN Code", controller.pinController,
                  keyboardType: TextInputType.number, icon: Icons.pin_drop),
              _buildDropdown("Country", controller.country,
                  controller.countryOptions,
                  icon: Icons.flag_outlined),
              _buildDropdown("State", controller.state, controller.stateOptions,
                  icon: Icons.map),
              _buildDropdown("City", controller.city, controller.cityOptions,
                  icon: Icons.location_on_outlined),

              const SizedBox(height: 16),

              _buildTextField("Website URL", controller.websiteController,
                  icon: Icons.language, keyboardType: TextInputType.url),
              _buildTextField("Admin Person Name", controller.adminNameController,
                  icon: Icons.person),
              _buildReadOnlyField(
                  label: "Organization Email",
                  value: "contact@dummyngo.org",
                  icon: Icons.email),
              _buildReadOnlyField(
                  label: "Organization Contact Number",
                  value: "+91 9876543210",
                  icon: Icons.phone),
              _buildGoogleLocationRow(controller),

              const SizedBox(height: 20),
              const Text("Upload Logo",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              _buildImagePicker(controller),

              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBlue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: controller.submitForm,
                  child: const Text(
                    "Save Changes",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- UI Helpers ---
  InputDecoration inputDecoration(String hint, {IconData? icon}) =>
      InputDecoration(
        prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: AppColors.lightBlue, width: 1.5),
        ),
      );

  Widget _buildTextField(String label, TextEditingController controller,
      {int maxLines = 1,
        TextInputType keyboardType = TextInputType.text,
        IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style:
            const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(fontSize: 14),
          decoration: inputDecoration(label, icon: icon),
        ),
      ]),
    );
  }

  Widget _buildDropdown(String label, RxString selectedValue,
      List<String> options,
      {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Obx(() {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: selectedValue.value.isEmpty
                    ? null
                    : selectedValue.value,
                items: options
                    .map((e) =>
                    DropdownMenuItem(
                        value: e,
                        child: Text(e, style: const TextStyle(fontSize: 14))))
                    .toList(),
                onChanged: (value) => selectedValue.value = value ?? '',
                decoration: inputDecoration(label, icon: icon),
              ),
            ]);
      }),
    );
  }

  Widget _buildReadOnlyField(
      {required String label, required String value, IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style:
            const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          readOnly: true,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
          decoration: inputDecoration(label, icon: icon),
        ),
      ]),
    );
  }

  // --- Google Map Row with Grey Border ---
  Widget _buildGoogleLocationRow(UpdateProfileController controller) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.grey.shade400, width: 1.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on_outlined,
                color: AppColors.lightBlue, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: controller.mapFetched.value
                  ? Text(
                controller.fetchedMapLocation.value,
                style: const TextStyle(
                    fontSize: 14,
                    color: Colors.green,
                    fontWeight: FontWeight.w600),
                overflow: TextOverflow.ellipsis,
              )
                  : const Text(
                "Google Location not fetched yet",
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(width: 10),
            if (!controller.mapFetched.value)
              ElevatedButton.icon(
                onPressed: controller.fetchMapLocation,
                icon: const Icon(Icons.my_location,
                    color: Colors.white, size: 18),
                label: const Text("Fetch",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              )
            else
              const Icon(Icons.check_circle,
                  color: Colors.green, size: 24),
          ],
        ),
      );
    });
  }

  // --- Upload Logo Card with Grey Border ---
  Widget _buildImagePicker(UpdateProfileController controller) {
    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            border: Border.all(color: Colors.grey.shade400, width: 1.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.upload_file, color: AppColors.lightBlue, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  controller.selectedImage.value == null
                      ? "Upload Logo"
                      : "Change Logo",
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
}
