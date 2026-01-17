import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class AddCampaignScreenController extends GetxController {
  // --- Separate Media Lists ---
  RxList<XFile> selectedImages = <XFile>[].obs;
  RxList<XFile> selectedVideos = <XFile>[].obs;

  RxString descriptionText = ''.obs;

  final ImagePicker _picker = ImagePicker();

  // --- Pick Multiple Images ---
  Future<void> pickImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      selectedImages.assignAll(images);
    }
  }

  // --- Pick One Video ---
  Future<void> pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      selectedVideos.assign(video);
    }
  }

  void removeImage(XFile file) {
    selectedImages.remove(file);
  }

  void removeVideo(XFile file) {
    selectedVideos.remove(file);
  }

  // --- Description Edit Popup ---
  void editDescriptionPopup(BuildContext context) {
    final TextEditingController tempController = TextEditingController(
      text: descriptionText.value.isEmpty
          ? "This is a sample campaign description."
          : descriptionText.value,
    );

    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tempController,
                  maxLines: null,
                  minLines: 15,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: () => Get.back(), child: const Text("Cancel")),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        descriptionText.value = tempController.text.trim();
                        Get.back();
                        Get.snackbar("Updated", "Description updated!");
                      },
                      child: const Text("Save"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
