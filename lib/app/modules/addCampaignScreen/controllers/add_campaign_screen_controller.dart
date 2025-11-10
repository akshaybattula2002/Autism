import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class AddCampaignScreenController extends GetxController {
  // --- Reactive Variables ---
  RxList<XFile> selectedMedia = <XFile>[].obs;
  RxString descriptionText = ''.obs;

  // Social channels
  RxBool isFacebookSelected = false.obs;
  RxBool isInstagramSelected = false.obs;
  RxBool isLinkedinSelected = false.obs;
  RxBool isTwitterSelected = false.obs;

  final ImagePicker _picker = ImagePicker();

  // --- Media Picker Methods ---
  Future<void> pickImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      selectedMedia.assignAll(images);
    }
  }

  Future<void> pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) selectedMedia.add(video);
  }

  void removeMediaAt(int index) {
    if (index >= 0 && index < selectedMedia.length) {
      selectedMedia.removeAt(index);
    }
  }

  // --- Description Edit Popup ---
  void editDescriptionPopup(BuildContext context) {
    final TextEditingController tempController = TextEditingController(
      text: descriptionText.value.isEmpty
          ? "This is a sample campaign description. You can modify this text."
          : descriptionText.value,
    );

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("Edit Description"),
        content: TextField(
          controller: tempController,
          maxLines: 8,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade100,
            hintText: "Enter campaign description",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(color: Colors.blueAccent, width: 1.2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),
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
              Get.snackbar("Updated", "Description updated successfully!",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.blueAccent.withOpacity(0.2),
                  colorText: Colors.black87);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  // --- Social Selection ---
  List<String> get selectedPlatforms {
    final List<String> selected = [];
    if (isInstagramSelected.value) selected.add("Instagram");
    if (isFacebookSelected.value) selected.add("Facebook");
    if (isLinkedinSelected.value) selected.add("LinkedIn");
    if (isTwitterSelected.value) selected.add("Twitter");
    return selected;
  }

  // --- Save Campaign ---
  void saveCampaign(String title) {
    final campaignData = {
      'title': title,
      'description': descriptionText.value,
      'media': selectedMedia.map((e) => e.path).toList(),
      'socialChannels': selectedPlatforms,
    };

    print("📦 Saved Campaign: $campaignData");
    Get.back();
  }
}
