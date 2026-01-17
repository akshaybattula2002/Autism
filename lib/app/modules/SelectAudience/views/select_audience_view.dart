import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/select_audience_controller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SelectAudienceView extends GetView<SelectAudienceController> {
  const SelectAudienceView({super.key});

  Widget _buildSocialCheckboxRow(
      String name, IconData icon, Color color, RxBool isSelected) {
    return Obx(() => Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
              child: Text(name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500))),
          Checkbox(
            value: isSelected.value,
            onChanged: (v) => isSelected.value = v ?? false,
            activeColor: color,
          ),
        ],
      ),
    ));
  }

  Widget _buildDropdown(
      {required String label,
        required RxString selectedValue,
        required List<String> options}) {
    return Obx(() => DropdownButtonFormField<String>(
      value: selectedValue.value.isEmpty ? null : selectedValue.value,
      decoration: InputDecoration(
        labelText: label,
        border:
        OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: options
          .map((e) => DropdownMenuItem(
        value: e,
        child: Text(e),
      ))
          .toList(),
      onChanged: (val) => selectedValue.value = val ?? '',
    ));
  }

  Widget _buildEmailSummary(RxList<String> availableContacts, RxBool isLoading) {
    return Obx(() {
      if (isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: CircularProgressIndicator(),
          ),
        );
      }

      final total = availableContacts.length;
      return Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            "Total Email Contacts: $total",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    });
  }

  Widget _buildWhatsappSummary(RxList<String> availableContacts, RxBool isLoading) {
    return Obx(() {
      if (isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: CircularProgressIndicator(),
          ),
        );
      }

      final total = availableContacts.length;
      return Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            "Total WhatsApp Contacts: $total",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Builder(builder: (context) {
        final TabController tabController = DefaultTabController.of(context)!;

        // Track active tab and log immediately when tab changes
        tabController.addListener(() {
          if (!tabController.indexIsChanging) {
            controller.activeTabIndex.value = tabController.index;
            controller.logCurrentTab(); // <-- prints Social/Email/WhatsApp
          }
        });

        return Scaffold(
          appBar: CustomAppBar(title: "Select Audience", showDrawerIcon: false),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TabBar(
                        labelColor: AppColors.lightBlue,
                        unselectedLabelColor: Colors.black,
                        indicatorColor: AppColors.lightBlue,
                        tabs: [
                          Tab(text: "Social"),
                          Tab(text: "Email"),
                          Tab(text: "WhatsApp"),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 500,
                        child: TabBarView(
                          children: [
                            // Social Tab
                            Column(
                              children: [
                                _buildSocialCheckboxRow(
                                    "Facebook",
                                    FontAwesomeIcons.facebook,
                                    Colors.blue,
                                    controller.isFacebookSelected),
                                _buildSocialCheckboxRow(
                                    "Instagram",
                                    FontAwesomeIcons.instagram,
                                    Colors.purple,
                                    controller.isInstagramSelected),
                                _buildSocialCheckboxRow(
                                    "LinkedIn",
                                    FontAwesomeIcons.linkedin,
                                    Colors.blue.shade700,
                                    controller.isLinkedinSelected),
                                _buildSocialCheckboxRow(
                                    "Twitter",
                                    FontAwesomeIcons.twitter,
                                    Colors.lightBlue,
                                    controller.isTwitterSelected),
                              ],
                            ),

                            // Email Tab
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 12),
                                  _buildDropdown(
                                      label: "Gender",
                                      selectedValue: controller.selectedEmailGender,
                                      options: controller.genders),
                                  const SizedBox(height: 12),
                                  _buildDropdown(
                                      label: "Profession",
                                      selectedValue: controller.selectedEmailProfession,
                                      options: controller.professions),
                                  const SizedBox(height: 12),
                                  ElevatedButton.icon(
                                    onPressed: controller.searchEmailContacts,
                                    icon: const Icon(Icons.search),
                                    label: const Text("Search Emails"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.white,
                                    ),
                                  ),
                                  _buildEmailSummary(controller.availableEmailContacts,
                                      controller.isLoadingEmail),
                                ],
                              ),
                            ),

                            // WhatsApp Tab
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 12),
                                  _buildDropdown(
                                      label: "Gender",
                                      selectedValue: controller.selectedWhatsappGender,
                                      options: controller.genders),
                                  const SizedBox(height: 12),
                                  _buildDropdown(
                                    label: "Profession",
                                    selectedValue: controller.selectedWhatsappProfession,
                                    options: controller.professions,
                                  ),
                                  const SizedBox(height: 12),
                                  ElevatedButton.icon(
                                    onPressed: controller.searchWhatsappContacts,
                                    icon: const Icon(Icons.search),
                                    label: const Text("Search Contact"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.white,
                                    ),
                                  ),
                                  _buildWhatsappSummary(controller.availableWhatsappContacts,
                                      controller.isLoadingWhatsapp),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.submitSelection,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.lightBlue,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "Submit",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
