import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../constants/appColors.dart';
import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // --- App Logo ---
                SizedBox(
                  height: 200,
                  child: Image.asset(
                    'assets/images/newApplogo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 16),

                // --- Login Title ---
                Text(
                  "Login to your account",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Enter your email or phone number to continue",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // --- Email / Phone Toggle ---
                Obx(
                      () => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      children: [
                        _buildToggleButton(
                          title: "Email",
                          isSelected: controller.isEmailSelected.value,
                          onTap: () => controller.toggleLoginMethod(true),
                        ),
                        _buildToggleButton(
                          title: "Phone",
                          isSelected: !controller.isEmailSelected.value,
                          onTap: () => controller.toggleLoginMethod(false),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // --- Input Field ---
                Obx(
                      () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: controller.emailOrPhoneController,

                        // ✅ Always show email keyboard type
                        keyboardType: TextInputType.emailAddress,

                        // ✅ Only apply digit filtering when phone is selected
                        inputFormatters: controller.isEmailSelected.value
                            ? []
                            : [FilteringTextInputFormatter.digitsOnly],

                        // ✅ Allow up to 20 digits for phone mode, unlimited for email
                        maxLength: controller.isEmailSelected.value ? null : 20,

                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: Colors.grey[100],
                          hintText: controller.isEmailSelected.value
                              ? "email@domain.com"
                              : "Enter your phone number",
                          contentPadding:
                          const EdgeInsets.symmetric(vertical: 16, horizontal: 16),

                          prefixIcon: controller.isEmailSelected.value
                              ? null
                              : Obx(
                                () => InkWell(
                              onTap: () {
                                _showCountryCodePopup(context);
                              },
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      controller.selectedCountryCode.value,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const Icon(Icons.arrow_drop_down),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      // --- Error message ---
                      if (controller.errorMessage.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, left: 4),
                          child: Text(
                            controller.errorMessage.value,
                            style: const TextStyle(color: Colors.red, fontSize: 13),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // --- Continue Button ---
// --- Continue Button ---
                Obx(() => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.continueToOtp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : const Text(
                      "Continue",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                )),
                const SizedBox(height: 24),

                // --- OR Divider ---
                Row(
                  children: [
                    Expanded(
                        child: Divider(
                            color: Colors.grey.shade300, thickness: 1.0)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        "or",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                    Expanded(
                        child: Divider(
                            color: Colors.grey.shade300, thickness: 1.0)),
                  ],
                ),
                const SizedBox(height: 24),

                // --- Google Login ---
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: controller.loginWithGoogle,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Image.asset(
                      'assets/images/google.png', // <-- replace with your image path
                      height: 20,
                      width: 20,
                    ),
                    label: const Text(
                      "Continue with Google",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper method to build toggle buttons ---
  Widget _buildToggleButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ]
                : [],
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // --- Show Country Code Popup ---
  void _showCountryCodePopup(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    final RxList<Map<String, String>> filteredCountries =
        controller.countries.toList().obs;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Country Code'),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // --- Search Bar ---
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Search country...',
                    prefixIcon: const Icon(Icons.search),
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  onChanged: (query) {
                    query = query.toLowerCase();
                    filteredCountries.value = controller.countries
                        .where((country) =>
                    country['name']!.toLowerCase().contains(query) ||
                        country['code']!.contains(query))
                        .toList();
                  },
                ),
                const SizedBox(height: 12),

                // --- Country List ---
                Expanded(
                  child: Obx(() {
                    if (filteredCountries.isEmpty) {
                      return const Center(
                        child: Text(
                          'No countries found',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredCountries.length,
                      itemBuilder: (context, index) {
                        final country = filteredCountries[index];
                        return ListTile(
                          title: Text('${country['name']} (${country['code']})'),
                          onTap: () {
                            controller.selectedCountryCode.value =
                            country['code']!;
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
