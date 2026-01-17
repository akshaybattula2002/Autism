import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:autism/app/constants/appColors.dart';
import '../controllers/consultant_registration_controller.dart';

class ConsultantRegistrationView extends StatelessWidget {
  const ConsultantRegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConsultantRegistrationController());

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Consultant Registration",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildTextField(
                  "Consultant Name", controller.nameController,
                  icon: Icons.person),

              _buildTextField(
                  "Email", controller.emailController,
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress),

              _buildTextField(
                  "Phone Number", controller.phoneController,
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone),

              _buildTextField(
                  "Address", controller.addressController,
                  icon: Icons.home_outlined,
                  maxLines: 2),

              _buildTextField(
                  "PIN Code", controller.pinController,
                  icon: Icons.pin_drop,
                  keyboardType: TextInputType.number),

              _buildTextField(
                  "Country", controller.countryController,
                  icon: Icons.flag),

              _buildTextField(
                  "State", controller.stateController,
                  icon: Icons.map),

              _buildTextField(
                  "City", controller.cityController,
                  icon: Icons.location_on),

              _buildTextField(
                  "Website URL", controller.websiteController,
                  icon: Icons.language,
                  keyboardType: TextInputType.url,
                  isOptional: true),

              _buildTextField(
                  "Describe Yourself", controller.descriptionController,
                  icon: Icons.info_outline,
                  maxLines: 3,
                  isOptional: true),

              const SizedBox(height: 16),
              _buildGoogleLocation(controller),
              const SizedBox(height: 25),

              Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.submitForm,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  )
                      : const Text(
                    "Submit",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              )),

            ],
          ),
        ),
      ),
    );
  }

  // --------------------- TEXT FIELD ---------------------

// --------------------- TEXT FIELD ---------------------

  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        IconData? icon,
        TextInputType keyboardType = TextInputType.text,
        int maxLines = 1,
        bool isOptional = false,
      }) {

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
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade100,
              prefixIcon: icon != null
                  ? Icon(icon, color: AppColors.lightBlue)
                  : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade600, width: 1.4),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.red),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.red, width: 1.4),
              ),
            ),

            // ✅ Removed all validations
          ),
        ],
      ),
    );
  }


  // --------------------- GOOGLE LOCATION SECTION ---------------------

  Widget _buildGoogleLocation(ConsultantRegistrationController controller) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey.shade100,
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on_outlined,
                color: AppColors.lightBlue, size: 26),

            const SizedBox(width: 10),

            Expanded(
              child: controller.mapFetched.value
                  ? Text(
                controller.fetchedLocation.value,
                style: const TextStyle(
                    color: Colors.green, fontWeight: FontWeight.bold),
              )
                  : const Text(
                "Location not fetched yet (Optional)",
                style: TextStyle(color: Colors.black54),
              ),
            ),

            controller.mapFetched.value
                ? const Icon(Icons.check_circle, color: Colors.green)
                : ElevatedButton(
              onPressed: controller.fetchLocation,
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue),
              child: const Text(
                "Fetch",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ],
        ),
      );
    });
  }
}
