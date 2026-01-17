import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';

class AssessmentQuestion2View extends StatefulWidget {
  const AssessmentQuestion2View({super.key});

  @override
  State<AssessmentQuestion2View> createState() =>
      _AssessmentQuestion2ViewState();
}

class _AssessmentQuestion2ViewState extends State<AssessmentQuestion2View> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController childNameCtrl = TextEditingController();
  final TextEditingController informantNameCtrl = TextEditingController();
  final TextEditingController relationCtrl = TextEditingController();
  final TextEditingController dobCtrl = TextEditingController();

  String? selectedGender;
  int ageYears = 0;
  int ageMonths = 0;

  InputDecoration inputDecoration({IconData? icon}) {
    return InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: AppColors.lightBlue) : null,
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 0.8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 0.8),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: AppColors.lightBlue, width: 1),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {IconData? icon,
        TextInputType keyboardType = TextInputType.text,
        int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            decoration: inputDecoration(icon: icon),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "$label is required";
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Gender",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            value: selectedGender,
            items: ["Male", "Female", "Other"]
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => setState(() => selectedGender = v),
            decoration: inputDecoration(),
            validator: (value) {
              if (value == null) return "Gender is required";
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDatePicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Date of Birth",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          TextFormField(
            controller: dobCtrl,
            readOnly: true,
            decoration: inputDecoration(icon: Icons.calendar_month),
            onTap: pickDate,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Date of Birth is required";
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2020),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      dobCtrl.text = DateFormat("yyyy-MM-dd").format(picked);
      calculateAge(picked);
    }
  }

  void calculateAge(DateTime dob) {
    DateTime today = DateTime.now();
    int years = today.year - dob.year;
    int months = today.month - dob.month;

    if (today.day < dob.day) months--;

    if (months < 0) {
      years--;
      months += 12;
    }

    setState(() {
      ageYears = years;
      ageMonths = months;
    });
  }

  @override
  Widget build(BuildContext context) {
    final assessmentId = Get.arguments["assessmentId"];
    final domainTitle = Get.arguments["domainTitle"];
    final childId = Get.arguments["child_id"];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: domainTitle ?? "Assessment",
        showDrawerIcon: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        /// ---------------------- FORM START -----------------------
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField("Child Name", childNameCtrl,
                  icon: Icons.child_care),
              _buildTextField("Informant Name", informantNameCtrl,
                  icon: Icons.person),
              _buildTextField("Relation with Child", relationCtrl,
                  icon: Icons.people),

              _buildDropdown(),
              _buildDatePicker(),

              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 20),
                child: Text(
                  "Age: $ageYears years, $ageMonths months",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      String ageCombined =
                          "$ageYears years, $ageMonths months";

                      Get.toNamed("/assessment-question3", arguments: {
                        "childName": childNameCtrl.text,
                        "informantName": informantNameCtrl.text,
                        "relation": relationCtrl.text,
                        "gender": selectedGender,
                        "dob": dobCtrl.text,
                        "age": ageCombined,
                        "assessmentId": assessmentId,
                        "child_id": childId,
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Proceed to Question",
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              )
            ],
          ),
        ),
        /// ---------------------- FORM END -----------------------
      ),
    );
  }
}
