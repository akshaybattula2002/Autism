import 'package:autism/app/constants/appColors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../controllers/add_contact_data_controller.dart';

class AddContactDataView extends GetView<AddContactDataController> {
  const AddContactDataView({super.key}); // NOW CONST ✔

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isEdit = controller.isEditMode.value;
      final int tabCount = isEdit ? 1 : 2;

      return DefaultTabController(
        length: tabCount,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(
              isEdit ? 'Edit Contact' : 'Add Contact Data',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            bottom: TabBar(
              indicatorColor: Colors.lightBlue,
              labelColor: Colors.lightBlue,
              unselectedLabelColor: Colors.grey,
              tabs: [
                const Tab(text: "Add Individual Record"),
                if (!isEdit) const Tab(text: "Bulk Upload"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _buildIndividualTab(context),
              if (!isEdit) _buildBulkUploadTab(context),
            ],
          ),
        ),
      );
    });
  }

  // ---------------- Individual Tab ----------------
  Widget _buildIndividualTab(BuildContext context) {

    // MOVED HERE → allows constructor to be const ✔
    final _formKey = GlobalKey<FormState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              label: "Full Name",
              hint: "Enter full name",
              selectedValue: controller.nameController,
              icon: Icons.person_outline,
            ),
            _buildDropdownField(
              label: "Gender",
              hint: "Select gender",
              selectedValue: controller.selectedGender,
              items: controller.genderList,
              icon: Icons.wc_outlined,
            ),
            Obx(() {
              if (controller.isProfessionsLoading.value &&
                  controller.professionList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              } else {
                return _buildDropdownField(
                  label: "Profession",
                  hint: "Select profession",
                  selectedValue: controller.selectedProfession,
                  items: controller.professionList,
                  icon: Icons.work_outline,
                );
              }
            }),
            _buildTextField(
              label: "Email ID",
              hint: "admin@gmail.com",
              icon: Icons.email_outlined,
              selectedValue: controller.emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            _buildTextField(
              label: "Phone Number",
              hint: "Enter Contact Number",
              icon: Icons.phone_outlined,
              selectedValue: controller.phoneController,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            const Text(
              "Social Channels",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.lightBlue,
              ),
            ),
            const SizedBox(height: 12),
            _buildSocialTextFieldRow(controller, FontAwesomeIcons.instagram,
                "Instagram", Colors.pinkAccent, controller.instagramController),
            const SizedBox(height: 12),
            _buildSocialTextFieldRow(controller, FontAwesomeIcons.facebook,
                "Facebook", Colors.blueAccent, controller.facebookController),
            const SizedBox(height: 12),
            _buildSocialTextFieldRow(controller, FontAwesomeIcons.linkedin,
                "LinkedIn", Colors.indigo, controller.linkedinController),
            const SizedBox(height: 12),
            _buildSocialTextFieldRow(controller, FontAwesomeIcons.xTwitter,
                "Twitter", Colors.black87, controller.twitterController),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          await controller.saveContact();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Obx(() => controller.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                        controller.isEditMode.value
                            ? "Update Contact"
                            : "Save Contact",
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13),
                      )),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.lightBlue,
                        side: const BorderSide(color: Colors.transparent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Bulk Upload Tab ----------------
  Widget _buildBulkUploadTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCard(
            title: "Bulk Upload Contacts",
            children: [
              Obx(() => OutlinedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                  await controller.pickCsvFile();
                },
                icon: const Icon(Icons.upload_file),
                label: Text(
                  controller.selectedCsvFile.value != null
                      ? "Selected: ${controller.selectedCsvFile.value!.path.split('/').last}"
                      : "Select CSV File",
                  style: TextStyle(
                    color: controller.selectedCsvFile.value != null
                        ? Colors.black87
                        : Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                  side: const BorderSide(color: AppColors.lightBlue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )),
              const SizedBox(height: 16),
              Obx(() => SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.selectedCsvFile.value == null ||
                      controller.isLoading.value
                      ? null
                      : () async {
                    await controller.uploadBulkCsv();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: controller.isLoading.value
                        ? Colors.grey
                        : AppColors.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        "Uploading...",
                        style: TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                    ],
                  )
                      : const Text(
                    "Upload All Contacts",
                    style: TextStyle(
                        color: Colors.white, fontSize: 16),
                  ),
                ),
              )),
              const SizedBox(height: 16),
              Obx(() => SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.isLoading.value
                      ? null
                      : () async {
                    await controller.fetchCsvFromApi();
                  },
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Open CSV Demo"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              )),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- Card Builder ----------------
  Widget _buildCard({required String title, required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty) ...[
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
          ],
          ...children,
        ],
      ),
    );
  }

  // ---------------- TextField Builder ----------------
  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController selectedValue,
    TextInputType keyboardType = TextInputType.text,
    bool isOptional = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: selectedValue,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.lightBlue),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            const BorderSide(color: AppColors.lightBlue, width: 1.5),
          ),
        ),
        validator: (value) {
          if (!isOptional && (value == null || value.trim().isEmpty)) {
            return "$label is required";
          }

          if (label == "Email ID" &&
              value != null &&
              value.isNotEmpty &&
              !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                  .hasMatch(value)) {
            return "Enter a valid email";
          }

          if (label == "Phone Number" &&
              value != null &&
              value.isNotEmpty &&
              !RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
            return "Phone must be 10–15 digits";
          }

          return null;
        },
      ),
    );
  }

  // ---------------- Social TextField Row ----------------
  Widget _buildSocialTextFieldRow(
      AddContactDataController ctrl,
      IconData icon,
      String label,
      Color color,
      TextEditingController textController, {
        bool isOptional = true,
      }) {
    return TextFormField(
      controller: textController,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: color),
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: 1.5),
        ),
      ),
      validator: (value) {
        if (!isOptional && (value == null || value.trim().isEmpty)) {
          return "$label is required";
        }
        return null;
      },
    );
  }

  // ---------------- Dropdown Field ----------------
  Widget _buildDropdownField({
    required String label,
    required String hint,
    required RxString selectedValue,
    required List<String> items,
    IconData? icon,
  }) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: DropdownButtonFormField<String>(
          value: selectedValue.value.isEmpty ? null : selectedValue.value,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon:
            icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.lightBlue),
            ),
          ),
          hint: Text(hint),
          items: items
              .map(
                (String value) => DropdownMenuItem(
              value: value,
              child: Text(value),
            ),
          )
              .toList(),
          onChanged: (value) {
            selectedValue.value = value ?? "";
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "$label is required";
            }
            return null;
          },
        ),
      );
    });
  }
}
