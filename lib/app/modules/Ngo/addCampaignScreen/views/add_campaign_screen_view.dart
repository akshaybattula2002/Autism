import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/add_campaign_screen_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AddCampaignScreenView extends GetView<AddCampaignScreenController> {
  const AddCampaignScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final TextEditingController titleController =
    TextEditingController(text: args['title'] ?? '');

    RxList<XFile> selectedMedia = <XFile>[].obs;

    // Social channels checkboxes
    RxBool isFacebookSelected = false.obs;
    RxBool isInstagramSelected = false.obs;
    RxBool isLinkedinSelected = false.obs;
    RxBool isTwitterSelected = false.obs;

    InputDecoration inputDecoration(String hint, {IconData? icon}) {
      return InputDecoration(
        prefixIcon: icon != null ? Icon(icon, color: Colors.blueAccent) : null,
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
    }

    // --- Media picker functions ---
    Future<void> pickImages() async {
      final ImagePicker picker = ImagePicker();
      final List<XFile>? images = await picker.pickMultiImage();
      if (images != null) selectedMedia.addAll(images);
    }

    Future<void> pickVideo() async {
      final ImagePicker picker = ImagePicker();
      final XFile? video = await picker.pickVideo(source: ImageSource.gallery);
      if (video != null) selectedMedia.add(video);
    }

    // --- Media Picker Card ---
    Widget _buildMediaPickerCard() {
      return Obx(() {
        return DefaultTabController(
          length: 2,
          child: Container(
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
                    Tab(icon: Icon(Icons.image), text: "Image"),
                    Tab(icon: Icon(Icons.video_collection), text: "Video"),
                  ],
                ),
                SizedBox(
                  height: 200,
                  child: TabBarView(
                    children: [
                      // --- Image Tab ---
                      selectedMedia.isEmpty
                          ? Center(
                        child: ElevatedButton.icon(
                          onPressed: pickImages,
                          icon: const Icon(Icons.photo,
                              color: Colors.black),
                          label: const Text("Upload Images"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.lightBlue,
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      )
                          : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: selectedMedia.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(width: 10),
                        itemBuilder: (_, index) {
                          final file = selectedMedia[index];
                          final isVideo = file.path.endsWith('.mp4') ||
                              file.path.endsWith('.mov');

                          Widget preview;
                          if (isVideo) {
                            preview = Container(
                              width: 200,
                              height: 200,
                              color: Colors.black12,
                              child: const Icon(Icons.videocam,
                                  color: Colors.green, size: 60),
                            );
                          } else {
                            preview = Image.file(
                              File(file.path),
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                            );
                          }

                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: preview,
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: IconButton(
                                  icon: const Icon(Icons.close,
                                      size: 24, color: Colors.red),
                                  onPressed: () =>
                                      selectedMedia.removeAt(index),
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      // --- Video Tab ---
                      selectedMedia.isEmpty
                          ? Center(
                        child: ElevatedButton.icon(
                          onPressed: pickVideo,
                          icon: const Icon(Icons.videocam,
                              color: Colors.black),
                          label: const Text("Upload Video"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.lightBlue,
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      )
                          : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: selectedMedia.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(width: 10),
                        itemBuilder: (_, index) {
                          final file = selectedMedia[index];
                          final isVideo = file.path.endsWith('.mp4') ||
                              file.path.endsWith('.mov');

                          Widget preview;
                          if (isVideo) {
                            preview = Container(
                              width: 200,
                              height: 200,
                              color: Colors.black12,
                              child: const Icon(Icons.videocam,
                                  color: Colors.green, size: 60),
                            );
                          } else {
                            preview = Image.file(
                              File(file.path),
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                            );
                          }

                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: preview,
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: IconButton(
                                  icon: const Icon(Icons.close,
                                      size: 24, color: Colors.red),
                                  onPressed: () =>
                                      selectedMedia.removeAt(index),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      });
    }

    Widget _buildSocialCheckboxRow(
        String name, IconData icon, Color color, RxBool isSelected) {
      return Obx(() => Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              child: Text(
                name,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            Checkbox(
              value: isSelected.value,
              onChanged: (v) => isSelected.value = v ?? false,
              activeColor: color,
            ),
          ],
        ),
      ));
    }

    // --- Description Section with Popup Edit ---
    Widget _buildDescriptionSection() {
      return Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Description",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.lightBlue,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: AppColors.lightBlue),
                onPressed: () => controller.editDescriptionPopup(context),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(
              controller.descriptionText.value.isEmpty
                  ? "No description yet. Click edit to add."
                  : controller.descriptionText.value,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ),
        ],
      ));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: "Add Campaign", showDrawerIcon: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Campaign Title
            _buildTextField(titleController, "Campaign Title",
                decorationBuilder: inputDecoration),
            const SizedBox(height: 16),

            // Media Upload Card
            _buildMediaPickerCard(),
            const SizedBox(height: 16),

            // Description with popup
            _buildDescriptionSection(),
            const SizedBox(height: 16),

            // --- Social Channels ---
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Social Channels",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.lightBlue),
              ),
            ),
            const SizedBox(height: 16),
            _buildSocialCheckboxRow("Instagram", FontAwesomeIcons.instagram,
                Colors.pinkAccent, isInstagramSelected),
            const SizedBox(height: 12),
            _buildSocialCheckboxRow("Facebook", FontAwesomeIcons.facebook,
                Colors.blueAccent, isFacebookSelected),
            const SizedBox(height: 12),
            _buildSocialCheckboxRow("LinkedIn", FontAwesomeIcons.linkedin,
                Colors.indigo, isLinkedinSelected),
            const SizedBox(height: 12),
            _buildSocialCheckboxRow("Twitter", FontAwesomeIcons.xTwitter,
                Colors.black87, isTwitterSelected),
            const SizedBox(height: 30),

            // --- Submit Button ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  controller.saveCampaign(titleController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  args['title'] != null ? 'Update Campaign' : 'Post',
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hint, {
        String? hintText,
        IconData? icon,
        int maxLines = 1,
        required InputDecoration Function(String, {IconData? icon})
        decorationBuilder,
      }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration:
      decorationBuilder(hint, icon: icon).copyWith(hintText: hintText ?? hint),
    );
  }
}
