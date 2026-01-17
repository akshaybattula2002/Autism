import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/add_campaign_screen_controller.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AddCampaignScreenView extends GetView<AddCampaignScreenController> {
  const AddCampaignScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final titleController = TextEditingController(text: args['title'] ?? "");

    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    InputDecoration inputDecoration(String hint, {IconData? icon}) {
      return InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        prefixIcon: icon != null ? Icon(icon, color: Colors.blueAccent) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      );
    }

    // MEDIA PICKER CARD
    Widget _buildMediaPickerCard() {
      return Obx(() {
        final images = controller.selectedImages;
        final videos = controller.selectedVideos;

        Widget buildMediaList(List<XFile> list, {bool isVideo = false}) {
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, index) {
              final file = list[index];
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: isVideo
                        ? Container(
                      width: 330,
                      height: 300,
                      color: Colors.black12,
                      child: const Icon(Icons.videocam, color: Colors.green, size: 60),
                    )
                        : Image.file(
                      File(file.path),
                      width: 330,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.red, size: 24),
                      onPressed: () => isVideo
                          ? controller.removeVideo(file)
                          : controller.removeImage(file),
                    ),
                  )
                ],
              );
            },
          );
        }

        Widget dummyPicker({required bool isVideo}) {
          return GestureDetector(
            onTap: () => isVideo ? controller.pickVideo() : controller.pickImages(),
            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(isVideo ? Icons.videocam : Icons.photo,
                  size: 60, color: Colors.grey.shade600),
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              const TabBar(
                labelColor: AppColors.lightBlue,
                unselectedLabelColor: Colors.black,
                indicatorColor: AppColors.lightBlue,
                tabs: [
                  Tab(text: "Image"),
                  Tab(text: "Video"),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 300,
                child: TabBarView(
                  children: [
                    images.isEmpty ? dummyPicker(isVideo: false) : buildMediaList(images),
                    videos.isEmpty ? dummyPicker(isVideo: true) : buildMediaList(videos, isVideo: true),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // DESCRIPTION
              Obx(() => Text(
                controller.descriptionText.value.isEmpty
                    ? "No description yet. Click edit to add."
                    : controller.descriptionText.value,
                style: const TextStyle(fontSize: 15),
              )),

              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.edit, color: Colors.redAccent),
                  onPressed: () => controller.editDescriptionPopup(context),
                ),
              )
            ],
          ),
        );
      });
    }

    // SUBMIT BUTTON HANDLER
    void _onSubmit(int currentTab) {
      if (_formKey.currentState!.validate()) {
        if (controller.descriptionText.value.trim().isEmpty) {
          Get.snackbar("Error", "Please enter description");
          return;
        }

        List<File> mediaToSend;

        if (currentTab == 0) {
          if (controller.selectedImages.isEmpty) {
            Get.snackbar("Error", "Please select at least one image");
            return;
          }
          mediaToSend = controller.selectedImages.map((x) => File(x.path)).toList();
        } else {
          if (controller.selectedVideos.isEmpty) {
            Get.snackbar("Error", "Please select at least one video");
            return;
          }
          mediaToSend = controller.selectedVideos.map((x) => File(x.path)).toList();
        }

        Get.toNamed('/select-audience', arguments: {
          'userId': args['userId'] ?? '',
          'title': titleController.text.trim(),
          'description': controller.descriptionText.value.trim(),
          'media': mediaToSend,
          'mediaType': currentTab == 0 ? 'image' : 'video',
        });
      }
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: CustomAppBar(title: "Add Campaign", showDrawerIcon: false),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildTextField(titleController, "Campaign Title",
                    decorationBuilder: inputDecoration),
                const SizedBox(height: 16),
                _buildMediaPickerCard(),
                const SizedBox(height: 16),

                // SUBMIT BUTTON
                Builder(
                  builder: (tabContext) {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.lightBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          final tab = DefaultTabController.of(tabContext).index;
                          _onSubmit(tab);
                        },
                        child: Text(
                          args['title'] != null ? "Update Campaign" : "Select Audience",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // UPDATED TO USE TextFormField FOR VALIDATION
  Widget _buildTextField(
      TextEditingController controller,
      String hint, {
        String? hintText,
        IconData? icon,
        int maxLines = 1,
        required InputDecoration Function(String, {IconData? icon}) decorationBuilder,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: decorationBuilder(hint, icon: icon).copyWith(
          hintText: hintText ?? hint,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$hint is required";
          }
          return null;
        },
      ),
    );
  }
}
