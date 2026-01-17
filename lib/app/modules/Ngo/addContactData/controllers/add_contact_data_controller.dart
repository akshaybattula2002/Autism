import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../data/Contact/contactSave_service.dart';
import '../../../../data/Contact/csvFile_service.dart';
import '../../../../data/Contact/fetchProfession_service.dart';

class AddContactDataController extends GetxController {
  final SaveContactApiService _saveContactApiService = SaveContactApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  var appUserId = ''.obs;
  var isLoading = false.obs;
  var isProfessionsLoading = false.obs; // Only for fetching professions
  var isEditMode = false.obs; // To know if it's edit mode
  late String contactId;
  var selectedCsvFile = Rxn<File>(); // 👈 to hold picked file
// Dropdown Options
  final List<String> genderList = ["Male", "Female", "Other"];
  var professionList = <String>[].obs;  // Observable list for dropdown

  var selectedGender = "".obs;
  var selectedProfession = "".obs;

  // Form Controllers
  var nameController = TextEditingController();
  var genderController = TextEditingController();
  var professionController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var instagramController = TextEditingController();
  var facebookController = TextEditingController();
  var linkedinController = TextEditingController();
  var twitterController = TextEditingController();
  final CsvFileService _csvFileService = CsvFileService();
  final ProfessionService _professionService = ProfessionService();

  @override
  void onInit() {
    super.onInit();
    _initializeData();   // <-- SAFE async call
  }
  Future<void> _initializeData() async {
    await _loadUserId();
    await loadProfessions();   // if needed
    _checkEditMode();
  }



  /// Fetch professions from API
  Future<void> loadProfessions() async {
    try {
      isProfessionsLoading.value = true;
      final list = await _professionService.fetchProfessions();
      professionList.value = list;

      if (list.isNotEmpty && selectedProfession.value.isEmpty) {
        selectedProfession.value = list[0];
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load professions: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isProfessionsLoading.value = false;
    }
  }

  // Load User ID
  Future<void> _loadUserId() async {
    try {
      final storedUserId = await _secureStorage.read(key: 'user_id');
      print("Loaded user ID: $storedUserId");

      if (storedUserId != null && storedUserId.isNotEmpty) {
        appUserId.value = storedUserId;
      } else {
        print("❌ User ID not found in secure storage!");
      }
    } catch (e) {
      print("❌ Error loading user id: $e");
    }
  }

  // Check if Edit Mode and Prefill Data
  void _checkEditMode() {
    final arguments = Get.arguments;
    if (arguments != null && arguments['isEdit'] == true) {
      isEditMode.value = true;
      final contactData = arguments['contactData'] ?? {};

      contactId = contactData['id'] ?? '';
      nameController.text = contactData['name'] ?? '';
      // genderController.text = contactData['gender'] ?? '';
      // professionController.text = contactData['profession'] ?? '';
      selectedGender.value = contactData['gender'] ?? '';
      selectedProfession.value = contactData['profession'] ?? '';
      emailController.text = contactData['email'] ?? '';
      phoneController.text = contactData['phone'] ?? '';
      instagramController.text = contactData['instagram'] ?? '';
      facebookController.text = contactData['facebook'] ?? '';
      linkedinController.text = contactData['linkedin'] ?? '';
      twitterController.text = contactData['twitter'] ?? '';
    }
  }

  // Save or Update Contact
// ------------------- SAVE CONTACT FIXED -------------------

  Future<void> saveContact() async {
    print("➡️ saveContact() called");

    if (appUserId.value.isEmpty) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "User ID is not available. Cannot save contact.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (nameController.text.trim().isEmpty ||
        (emailController.text.trim().isEmpty &&
            phoneController.text.trim().isEmpty)) {
      isLoading.value = false;
      Get.snackbar(
        "Validation Error",
        "Please enter name and at least email or phone number.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    print("⏳ Saving contact...");

    try {
      final response = await _saveContactApiService.saveContact(
        userId: appUserId.value,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        gender: selectedGender.value,
        profession: selectedProfession.value,
        instagram: instagramController.text.trim(),
        facebook: facebookController.text.trim(),
        linkedin: linkedinController.text.trim(),
        twitter: twitterController.text.trim(),
        contactId: isEditMode.value ? contactId : null,
      );

      print("✔️ Save Contact API Response: $response");
      print("Response TYPE: ${response.runtimeType}");

      if (response == null || response.isEmpty) {
        throw "Empty response from server";
      }

      // ------------- FIXED RESPONSE CHECK ----------------
      final bool isSuccess =
          (response['status'] == 'success') ||
              (response['data']?['status'] == 'success');

      if (isSuccess) {
        Get.snackbar(
          "Success",
          response['message'] ?? "Contact saved successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );

        if (!isEditMode.value) _clearFields();

        // -------- Go back safely after save --------
        Future.delayed(const Duration(milliseconds: 800), () {
          Get.back(result: true);   // returning true will help refresh
        });
      } else {
        throw response['message'] ?? "Unknown error occurred";
      }
    } catch (e) {
      print("❌ Error in saveContact(): $e");

      if (e.toString().contains('409')) {
        Get.snackbar(
          "Already Exists",
          "Contact already exists!",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          e.toString(),
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }




  // ------------------- Pick CSV File -------------------
  Future<void> pickCsvFile() async {
    print("Picking CSV file...");
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
      );

      if (result != null && result.files.single.path != null) {
        selectedCsvFile.value = File(result.files.single.path!);
        Get.snackbar(
          "File Selected",
          "File: ${result.files.single.name}",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          "No File Selected",
          "Please select a CSV file.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error Picking File",
        e.toString(),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }



  // ------------------- Upload Bulk CSV -------------------
  Future<void> uploadBulkCsv() async {
    final file = selectedCsvFile.value;
    if (file == null) {
      Get.snackbar(
        "Error",
        "Please select a CSV file first.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    if (appUserId.value.isEmpty) {
      Get.snackbar(
        "Error",
        "User ID not found.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await _saveContactApiService.uploadBulkContacts(
        userId: appUserId.value,
        csvFile: file,
      );

      if (response['status'] == 'success') {
        // Extract key details safely
        final total = response['total_records'] ?? 0;
        final inserted = response['inserted_records'] ?? 0;
        final duplicates = response['duplicate_records'] ?? 0;

        final message = StringBuffer()
          ..writeln(response['message'] ?? "Bulk upload processed.")
          ..writeln("📋 Total Records: $total")
          ..writeln("✅ Inserted: $inserted")
          ..writeln("⚠️ Duplicates: $duplicates");

        Get.snackbar(
          "Upload Summary",
          message.toString(),
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 5),
        );

        selectedCsvFile.value = null; // clear file after upload
      } else {
        Get.snackbar(
          "Failed",
          response['message'] ?? "Bulk upload failed.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCsvFromApi() async {
    try {
      isLoading.value = true;

      // Fetch CSV URL
      final csvUrl = await _csvFileService.fetchCsvFile();
      print("Fetched CSV URL: $csvUrl");

      final uri = Uri.tryParse(csvUrl);
      if (uri != null) {
        // Use platformDefault to let Android handle it properly
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
        );

        if (!launched) {
          print("Could not launch CSV URL: $csvUrl");
          Get.snackbar(
            "Error",
            "Could not launch CSV URL.",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            "Success",
            "CSV opened in browser.",
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      } else {
        print("Invalid CSV URL: $csvUrl");
        Get.snackbar(
          "Error",
          "Invalid CSV URL.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("Failed to fetch CSV: $e");
      print(stackTrace);

      Get.snackbar(
        "Error",
        "Failed to fetch CSV: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _clearFields() {
    nameController.clear();
    genderController.clear();
    professionController.clear();
    emailController.clear();
    phoneController.clear();
    instagramController.clear();
    facebookController.clear();
    linkedinController.clear();
    twitterController.clear();
  }



  @override
  void onClose() {
    nameController.dispose();
    genderController.dispose();
    professionController.dispose();
    emailController.dispose();
    phoneController.dispose();
    instagramController.dispose();
    facebookController.dispose();
    linkedinController.dispose();
    twitterController.dispose();
    super.onClose();
  }
}
