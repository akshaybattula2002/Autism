import 'package:autism/app/constants/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ngodetails1_controller.dart';

class Ngodetails1View extends StatefulWidget {
  const Ngodetails1View({super.key});

  @override
  State<Ngodetails1View> createState() => _Ngodetails1ViewState();
}

class _Ngodetails1ViewState extends State<Ngodetails1View> {
  late final Ngodetails1Controller controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(Ngodetails1Controller());

    final arguments = Get.arguments;
    if (arguments != null && arguments['ngoId'] != null) {
      final profileData = arguments['profileData'] ?? {};
      controller.setEditMode(arguments['ngoId'], profileData);
    }

    controller.loadUserData(); // load phone/email from secure storage
  }

  @override
  Widget build(BuildContext context) {
    final organizationTypes = ['NGO', 'NPO'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEditMode.value
              ? 'Edit Organization Details'
              : 'Registration Details',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        )),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDropdown(
                "Organization Type",
                controller.selectedOrganizationType,
                organizationTypes,
                icon: Icons.business,
              ),
              // ... rest of your form fields remain the same
              _buildTextField("Organization Name", controller.nameController,
                  icon: Icons.business),
              _buildTextField("PAN / TAN", controller.panController,
                  icon: Icons.confirmation_num),
              _buildTextField("GST Number", controller.gstController,
                  icon: Icons.receipt_long),
              _buildTextField("No. of Employees", controller.employeesController,
                  keyboardType: TextInputType.number, icon: Icons.people),
              _buildTextField("No. of Branches", controller.branchesController,
                  keyboardType: TextInputType.number, icon: Icons.location_city),
              _buildTextField("Address", controller.addressController,
                  maxLines: 3, icon: Icons.home_outlined),
              _buildTextField("PIN Code", controller.pinController,
                  keyboardType: TextInputType.number, icon: Icons.pin_drop),
              _buildTextField("Country", controller.countryController,
                  icon: Icons.flag_outlined),
              _buildTextField("State", controller.stateController,
                  icon: Icons.map),
              _buildTextField("City", controller.cityController,
                  icon: Icons.location_on_outlined),
              _buildTextField("Website URL", controller.websiteController,
                  icon: Icons.language,
                  keyboardType: TextInputType.url,
                  isOptional: true),
              _buildTextField("Admin Person Name", controller.adminNameController,
                  icon: Icons.person),
              // 📧 Organization Email field
              Obx(() {
                if (controller.isEmailVerified.value) {
                  return _buildReadOnlyField(
                    label: "Organization Email",
                    value: controller.organizationEmail.value,
                    icon: Icons.email,
                  );
                } else {
                  return _buildEditableVerifyField(
                    label: "Organization Email",
                    controller: TextEditingController(text: controller.organizationEmail.value),
                    icon: Icons.email,
                    onVerify: (email) => controller.verifyEmail(email),
                  );
                }
              }),

              // 📞 Organization Phone field
              Obx(() {
                if (controller.isPhoneVerified.value) {
                  return _buildReadOnlyField(
                    label: "Organization Contact Number",
                    value: controller.organizationPhone.value,
                    icon: Icons.phone,
                  );
                } else {
                  return _buildEditableVerifyField(
                    label: "Organization Contact Number",
                    controller: TextEditingController(text: controller.organizationPhone.value),
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                    onVerify: (phone) => controller.verifyPhone(phone),
                  );
                }
              }),

              _buildTextField("Describe Yourself",
                  controller.descriptionController,
                  maxLines: 3,
                  icon: Icons.info_outline,
                  isOptional: true),
              const SizedBox(height: 16),
              _buildGoogleLocationRow(controller),
              const SizedBox(height: 20),
              const Text(
                "Upload Logo (Optional)",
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

  // ... other methods remain the same

  InputDecoration inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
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
        borderSide: const BorderSide(color: AppColors.lightBlue, width: 1.5),
      ),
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
              if (label == "PIN Code") {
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
              // Validate PAN Card format (should be 10 characters, and in the pattern: XXXXXXXX, X being uppercase letters and digits)
              if (label == "PAN / TAN") {
                if (value == null || value.isEmpty) {
                  return '$label is required';
                }
                if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(value)) {
                  return 'Invalid PAN card format';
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



  Widget _buildReadOnlyField({
    required String label,
    required String value,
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
          TextField(
            controller: TextEditingController(text: value),
            readOnly: true,
            keyboardType: keyboardType,
            style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
            decoration: inputDecoration(label, icon: icon),
          ),
        ],
      ),
    );
  }

  // FIXED DROPDOWN METHOD
  Widget _buildDropdown(String label, RxString selectedValue,
      List<String> options, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Obx(() {
            return DropdownButtonFormField<String>(
              value: selectedValue.value.isNotEmpty ? selectedValue.value : null,
              items: options
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(fontSize: 14)),
              ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  selectedValue.value = value;
                }
              },
              decoration: inputDecoration(label, icon: icon ?? Icons.business),
              isExpanded: true,
              hint: const Text("Select Organization Type"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '$label is required'; // Show custom error message
                }
                return null;
              },
            );
          }),
        ],
      ),
    );
  }


  // ... other methods remain the same
  Widget _buildImagePicker(Ngodetails1Controller controller) {
    return Obx(() {
      return GestureDetector(
        onTap: controller.pickImage,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            border: Border.all(color: Colors.grey.shade300, width: 1.5),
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

  Widget _buildGoogleLocationRow(Ngodetails1Controller controller) {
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
                "Google Location not fetched yet (Optional)",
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
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              )
            else
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
          ],
        ),
      );
    });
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
                child: TextFormField(
                  controller: controller,
                  keyboardType: keyboardType,
                  decoration: inputDecoration(label, icon: icon),

                  // ✅ Phone Validation added here
                  validator: (value) {
                    if (label == "Organization Contact Number") {
                      if (value == null || value.isEmpty) {
                        return "Contact Number is required";
                      }
                      if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
                        return "Contact number must be 10–15 digits";
                      }
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(width: 8),

              ElevatedButton(
                onPressed: () {
                  // Validate before verifying
                  if ((controller.text).isEmpty ||
                      !RegExp(r'^[0-9]{10,15}$').hasMatch(controller.text)) {
                    Get.snackbar("Invalid Number",
                        "Contact number must be 10–15 digits",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white);
                    return;
                  }
                  onVerify(controller.text);
                },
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

}