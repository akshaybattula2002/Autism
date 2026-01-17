import 'package:autism/app/modules/consultant/consultantRegistration/views/consultant_registration_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../Parents/parentDetails/views/parent_details_view.dart';
import '../../ngodetails1/views/ngodetails1_view.dart';
import '../controllers/create_controller.dart';

class CreateView extends GetView<CreateController> {
  const CreateView({super.key}); // ✅ Now const constructor

  // Must be static const to use with const constructor
  static const List<Color> cardColors = [
    AppColors.orange,
    AppColors.darkBlue,
    AppColors.lightOrange,
    AppColors.lightBlue,
  ];

  static const List<Color> cardSelectionColors = [
    AppColors.orange,
    AppColors.darkBlue,
    AppColors.lightOrange,
    AppColors.lightBlue,
  ];

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Parent / Guardian',
      'NGO / NPO',
      'Consultant / Specialist',
      'Care Center / Doctor',
      'Pre-school',
    ];

    final icons = [
      Icons.family_restroom,
      Icons.people_alt,
      Icons.person_outline,
      Icons.local_hospital,
      Icons.school,
    ];

    final descriptions = [
      'Sign up to find educational support for your children',
      'Register your organization to provide educational support',
      'Offer your consulting or specialist services',
      'Provide healthcare and care services for children',
      'Register your pre-school to enroll students',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select your Profile'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 👋 Centered Welcome Header
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.person,
                  size: 48,
                  color: AppColors.darkBlue,
                ),
                const SizedBox(width: 20),
                const Text(
                  'Welcome User',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBlue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // 🧩 The ListView
            Expanded(
              child: ListView.separated(
                itemCount: titles.length,
                separatorBuilder: (_, __) => const SizedBox(height: 20),
                itemBuilder: (context, index) {
                  final color = cardColors[index % cardColors.length];
                  final selectedColor =
                  cardSelectionColors[index % cardSelectionColors.length];

                  return Obx(
                        () => _CreateProfileCard(
                      title: titles[index],
                      description: descriptions[index],
                      icon: icons[index],
                      color: color,
                      selectedColor: selectedColor,
                      isSelected: controller.selectedUserType.value == index,
                      onTap: () {
                        controller.selectUserType(index);

                        if (index == 0) {
                          Get.to(
                                () => ParentDetailsView(),
                            arguments: {
                              'user_type': index,
                              'user_type_title': titles[index],
                            },
                          );
                        }
                        else if (index == 1) {
                          Get.to(
                                () => Ngodetails1View(),
                            arguments: {
                              'user_type': index,
                              'user_type_title': titles[index],
                            },
                          );
                        }
                        else if (index == 2) {
                          Get.to(
                                () => ConsultantRegistrationView(), // <--- your new screen
                            arguments: {
                              'user_type': index,
                              'user_type_title': titles[index],
                            },
                          );
                        }

                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateProfileCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Color selectedColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _CreateProfileCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.selectedColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final mainColor = isSelected ? selectedColor : color;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: isSelected ? mainColor.withOpacity(0.9) : Colors.transparent,
            width: isSelected ? 3 : 0,
          ),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: mainColor.withOpacity(0.15),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(50),
                  bottomLeft: Radius.circular(50),
                ),
              ),
              child: Icon(icon, color: mainColor, size: 42),
            ),
            Positioned(
              left: 80,
              right: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 80,
                decoration: BoxDecoration(
                  color: mainColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 13.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
