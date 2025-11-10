import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/Contact/contactSave_service.dart';
import '../../../data/Contact/csvFile_service.dart';

class AddContactDataController extends GetxController {
  final SaveContactApiService _saveContactApiService = SaveContactApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  var appUserId = ''.obs;
  var isLoading = false.obs;
  var isEditMode = false.obs; // To know if it's edit mode
  late String contactId;
  var selectedCsvFile = Rxn<File>(); // 👈 to hold picked file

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

  @override
  void onInit() {
    super.onInit();
    _loadUserId();
    _checkEditMode();
  }

  // Load User ID
  Future<void> _loadUserId() async {
    try {
      final storedUserId = await _secureStorage.read(key: 'user_id');
      if (storedUserId == null || storedUserId.isEmpty) {
        Get.snackbar(
          "Error",
          "User ID not found.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      } else {
        appUserId.value = storedUserId;
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load user ID: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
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
      genderController.text = contactData['gender'] ?? '';
      professionController.text = contactData['profession'] ?? '';
      emailController.text = contactData['email'] ?? '';
      phoneController.text = contactData['phone'] ?? '';
      instagramController.text = contactData['instagram'] ?? '';
      facebookController.text = contactData['facebook'] ?? '';
      linkedinController.text = contactData['linkedin'] ?? '';
      twitterController.text = contactData['twitter'] ?? '';
    }
  }

  // Save or Update Contact
  Future<void> saveContact() async {
    if (appUserId.value.isEmpty) {
      Get.snackbar(
        "Error",
        "User ID is not available. Cannot save contact.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (nameController.text.trim().isEmpty ||
        (emailController.text.trim().isEmpty && phoneController.text.trim().isEmpty)) {
      Get.snackbar(
        "Validation Error",
        "Please enter name and at least email or phone number.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await _saveContactApiService.saveContact(
        userId: appUserId.value,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        gender: genderController.text.trim(),
        profession: professionController.text.trim(),
        instagram: instagramController.text.trim(),
        facebook: facebookController.text.trim(),
        linkedin: linkedinController.text.trim(),
        twitter: twitterController.text.trim(),
        contactId: isEditMode.value ? contactId : null, // pass ID if editing
      );

      if (response['status'] == 'success') {
        Get.snackbar(
          "Success",
          response['message'] ?? "Contact saved successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );

        if (!isEditMode.value) _clearFields();

        Future.delayed(const Duration(seconds: 2), () {
          Get.back();
        });
      }
    } catch (e) {
      String errorMessage = "Something went wrong!";
      if (e.toString().contains('status code: 409')) {
        errorMessage = "Contact already exists!";
        Get.snackbar(
          "Already Exists",
          errorMessage,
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
