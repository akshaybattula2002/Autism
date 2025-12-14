import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:quickalert/quickalert.dart';
import '../../../../data/ProfileSave/emailPhoneVerify_service.dart';
import '../../../../data/ProfileSave/profileSave_service.dart';
import '../../../../routes/app_pages.dart';
import 'package:http/http.dart' as http;

class Ngodetails1Controller extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final panController = TextEditingController();
  final gstController = TextEditingController();
  final employeesController = TextEditingController();
  final branchesController = TextEditingController();
  final addressController = TextEditingController();
  final pinController = TextEditingController();
  final websiteController = TextEditingController();
  final adminNameController = TextEditingController();
  final descriptionController = TextEditingController();

  final countryController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final ProfilePhoneOrEmailVerifyService _verifyService = ProfilePhoneOrEmailVerifyService();

  var selectedOrganizationType = ''.obs;
  var isLoading = false.obs;
  var isEditMode = false.obs;
  var ngoId = ''.obs;

  var selectedImage = Rxn<File>();
  var mapFetched = false.obs;
  var fetchedMapLocation = ''.obs;

  // Secure storage
  final _storage = const FlutterSecureStorage();
  var organizationEmail = ''.obs;
  var organizationPhone = ''.obs;

  // New verification flags
  var isEmailVerified = false.obs;
  var isPhoneVerified = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get arguments when controller is initialized
    final arguments = Get.arguments;
    if (arguments != null && arguments['ngoId'] != null) {
      final profileData = arguments['profileData'] ?? {};
      setEditMode(arguments['ngoId'], profileData);
    }

    loadUserData(); // load phone/email from secure storage
  }

  // Set edit mode and populate existing data
  void setEditMode(String id, Map<String, dynamic> profileData) {
    isEditMode.value = true;
    ngoId.value = id;
    populateFormData(profileData);
  }

  // Populate form with existing data
  void populateFormData(Map<String, dynamic> data) {
    print("=== POPULATING FORM WITH EXISTING DATA ===");

    // Populate text controllers
    nameController.text = data["ngo_name"]?.toString() ?? '';
    panController.text = data["pan"]?.toString() ?? '';
    gstController.text = data["gst"]?.toString() ?? '';
    employeesController.text = data["emp"]?.toString() ?? '';
    branchesController.text = data["branch"]?.toString() ?? '';
    addressController.text = data["address"]?.toString() ?? '';
    pinController.text = data["pin"]?.toString() ?? '';
    countryController.text = data["country"]?.toString() ?? '';
    stateController.text = data["state"]?.toString() ?? '';
    cityController.text = data["city"]?.toString() ?? '';
    websiteController.text = data["url"]?.toString() ?? '';
    adminNameController.text = data["person_name"]?.toString() ?? '';
    descriptionController.text = data["description"]?.toString() ?? '';

    // Populate organization type
    selectedOrganizationType.value = data["organization_type"]?.toString() ?? '';

    // Populate email and phone
    organizationEmail.value = data["email"]?.toString() ?? '';
    organizationPhone.value = data["mobile"]?.toString() ?? '';

    // Populate map location
    fetchedMapLocation.value = data["map"]?.toString() ?? '';
    mapFetched.value = fetchedMapLocation.value.isNotEmpty;

    // Set verification status based on existing data
    isEmailVerified.value = organizationEmail.value.isNotEmpty;
    isPhoneVerified.value = organizationPhone.value.isNotEmpty;

    print("✅ Form populated with existing data");
    print("NGO Name: ${nameController.text}");
    print("Email: ${organizationEmail.value}");
    print("Phone: ${organizationPhone.value}");
    print("Organization Type: ${selectedOrganizationType.value}");
    print("======================================");
  }

  Future<void> loadUserData() async {
    // Only load from storage if we're not in edit mode or if email/phone is empty
    if (!isEditMode.value || organizationEmail.value.isEmpty) {
      final storedEmail = await _storage.read(key: 'email') ?? '';
      if (storedEmail.isNotEmpty) {
        organizationEmail.value = storedEmail;
      }
    }

    if (!isEditMode.value || organizationPhone.value.isEmpty) {
      final storedPhone = await _storage.read(key: 'phone') ?? '';
      if (storedPhone.isNotEmpty) {
        organizationPhone.value = storedPhone;
      }
    }

    // If data exists, mark as verified and read-only
    isEmailVerified.value = organizationEmail.value.isNotEmpty;
    isPhoneVerified.value = organizationPhone.value.isNotEmpty;
  }

  void pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) selectedImage.value = File(pickedFile.path);
  }

  // ----------------------- EMAIL VERIFICATION -----------------------
  Future<void> verifyEmail(String email) async {
    if (email.trim().isEmpty) {
      QuickAlert.show(
        context: Get.context!,
        type: QuickAlertType.error,
        title: "Error",
        text: "Please enter an email address",
      );
      return;
    }

    try {
      QuickAlert.show(
        context: Get.context!,
        type: QuickAlertType.loading,
        title: "Sending OTP",
        text: "Please wait while we send an OTP to $email...",
      );

      final response = await _verifyService.sendOtp(emailMobile: email);
      Get.back(); // close loading spinner

      final status = response['status']?.toString().toLowerCase() ?? '';
      final message = response['message'] ?? 'Unexpected response from server.';

      if (status == 'exist') {
        // ❌ Already registered
        Get.snackbar(
          "Already Registered",
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        );
        return;
      } else if (status == 'unique') {
        // ✅ OTP successfully sent
        await QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.success,
          title: "OTP Sent",
          text: message,
          confirmBtnText: "OK",
        );

        await _showOtpDialog(email, isEmail: true);
      } else {
        // ⚠️ Unexpected case
        Get.snackbar(
          "Error",
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade700,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      Get.back();
      Get.snackbar(
        "Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 3),
      );
    }
  }

  // ----------------------- PHONE VERIFICATION -----------------------
  Future<void> verifyPhone(String phone) async {
    if (phone.trim().isEmpty) {
      QuickAlert.show(
        context: Get.context!,
        type: QuickAlertType.error,
        title: "Error",
        text: "Please enter a phone number",
      );
      return;
    }

    try {
      QuickAlert.show(
        context: Get.context!,
        type: QuickAlertType.loading,
        title: "Sending OTP",
        text: "Please wait while we send an OTP to $phone...",
      );

      final response = await _verifyService.sendOtp(emailMobile: phone);
      Get.back(); // close loading spinner

      final status = response['status']?.toString().toLowerCase() ?? '';
      final message = response['message'] ?? 'Unexpected response from server.';

      if (status == 'exist') {
        // ❌ Already registered
        Get.snackbar(
          "Already Registered",
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        );
        return;
      } else if (status == 'unique') {
        // ✅ OTP successfully sent
        await QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.success,
          title: "OTP Sent",
          text: message,
          confirmBtnText: "OK",
        );

        await _showOtpDialog(phone, isEmail: false);
      } else {
        // ⚠️ Unexpected case
        Get.snackbar(
          "Error",
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade700,
          colorText: Colors.white,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      Get.back();
      Get.snackbar(
        "Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 3),
      );
    }
  }

  // ----------------------- OTP DIALOG (QuickAlert Input Version) -----------------------
  Future<void> _showOtpDialog(String emailOrPhone, {required bool isEmail}) async {
    final otpController = TextEditingController();

    await QuickAlert.show(
      context: Get.context!,
      type: QuickAlertType.custom,
      barrierDismissible: false,
      confirmBtnText: "Verify",
      cancelBtnText: "Cancel",
      confirmBtnColor: Colors.green,
      showCancelBtn: true,
      title: isEmail ? "Verify Email" : "Verify Phone",
      text: "Enter the OTP sent to $emailOrPhone",
      widget: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: TextField(
          controller: otpController,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 6,
          style: const TextStyle(fontSize: 18, letterSpacing: 4),
          decoration: InputDecoration(
            hintText: "Enter OTP",
            counterText: "",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
        ),
      ),
      onConfirmBtnTap: () async {
        if (otpController.text.trim().isEmpty) {
          QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.warning,
            title: "Missing OTP",
            text: "Please enter the OTP to verify.",
          );
          return;
        }

        Get.back(); // close current QuickAlert
        QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.loading,
          title: "Verifying OTP",
          text: "Please wait...",
        );

        try {
          await _verifyService.verifyOtp(
            emailMobile: emailOrPhone,
            otp: otpController.text.trim(),
          );
          Get.back(); // close loading

          if (isEmail) {
            isEmailVerified.value = true;
            organizationEmail.value = emailOrPhone;
            await _storage.write(key: 'email', value: emailOrPhone);
          } else {
            isPhoneVerified.value = true;
            organizationPhone.value = emailOrPhone;
            await _storage.write(key: 'phone', value: emailOrPhone);
          }

          QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.success,
            title: "Verified",
            text: "${isEmail ? 'Email' : 'Phone'} verified successfully!",
          );
        } catch (e) {
          Get.back();
          QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.error,
            title: "Verification Failed",
            text: e.toString(),
          );
        }
      },
    );
  }

  void submitForm() async {
    // ✅ Check email verification only if user entered an email
    if (organizationEmail.value.isNotEmpty && !isEmailVerified.value) {
      Get.snackbar(
        "Verification Required",
        "Please verify your email before submitting.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    // ✅ Check phone verification only if user entered a phone number
    if (organizationPhone.value.isNotEmpty && !isPhoneVerified.value) {
      Get.snackbar(
        "Verification Required",
        "Please verify your phone number before submitting.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    // ✅ Validate mandatory organization fields
    if (selectedOrganizationType.value.isEmpty) {
      Get.snackbar("Validation Error", "Please select Organization Type");
      return;
    }
    if (nameController.text.trim().isEmpty) {
      Get.snackbar("Validation Error", "Please enter Organization Name");
      return;
    }
    if (panController.text.trim().isEmpty) {
      Get.snackbar("Validation Error", "Please enter PAN / TAN");
      return;
    }

    isLoading.value = true;

    try {
      final profileService = ProfileService();
      http.MultipartFile? logoFile;

      if (selectedImage.value != null) {
        logoFile = await http.MultipartFile.fromPath(
          'logo',
          selectedImage.value!.path,
        );
      }

      // Use the same saveProfile function for both create and edit
      // Pass ngoId only when in edit mode
      final response = await profileService.saveProfile(
        ngoId: isEditMode.value ? ngoId.value : null, // Pass ID only for edit mode
        organizationType: selectedOrganizationType.value,
        ngoName: nameController.text,
        pan: panController.text,
        gst: gstController.text,
        emp: employeesController.text,
        branch: branchesController.text,
        address: addressController.text,
        country: countryController.text,
        state: stateController.text,
        city: cityController.text,
        pin: pinController.text,
        map: fetchedMapLocation.value,
        logo: logoFile,
        url: websiteController.text,
        typeId: '1',
        personName: adminNameController.text,
        description: descriptionController.text,
        email: organizationEmail.value,
        phone: organizationPhone.value,
      );

      // ✅ Check API response and save user_type_id (only for create mode)
      if (!isEditMode.value && response["status"] == "success") {
        final userTypeId = response["user_type_id"]?.toString() ?? "";
        final ngoName = response["ngo_name"]?.toString() ?? "";

        if (userTypeId.isNotEmpty) {
          await _storage.write(key: "user_type_id", value: userTypeId);
          print("✅ user_type_id saved in secure storage: $userTypeId");
        }

        // ✅ Save NGO name as user_name
        if (ngoName.isNotEmpty) {
          await _storage.write(key: "user_name", value: ngoName);
          print("✅ user_name saved in secure storage: $ngoName");
        }
      }

      // Show success snackbar
      Get.snackbar(
        "Success",
        response["message"] ?? (isEditMode.value ? "Profile updated successfully" : "Profile saved successfully"),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 3),
      );

      // Navigate back after successful update/create
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (isEditMode.value) {
          // Edit mode → go back
          Get.back();
        } else {
          // Create mode → go to Dashboard
          Get.offAllNamed(Routes.DASHBOARD); // Replace with your actual dashboard route
        }
      });

    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to ${isEditMode.value ? 'update' : 'save'} profile: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void fetchMapLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Location Disabled", "Please enable location services.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("Permission Denied", "Location permission is required.");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar("Permission Denied",
            "Location permission permanently denied. Enable it from settings.");
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      fetchedMapLocation.value =
      "Lat: ${position.latitude}, Long: ${position.longitude}";
      mapFetched.value = true;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch location");
      mapFetched.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    panController.dispose();
    gstController.dispose();
    employeesController.dispose();
    branchesController.dispose();
    addressController.dispose();
    pinController.dispose();
    websiteController.dispose();
    adminNameController.dispose();
    descriptionController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    super.onClose();
  }
}