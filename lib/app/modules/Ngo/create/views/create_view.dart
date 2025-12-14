import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../Parents/parentDetails/views/parent_details_view.dart';
import '../../ngodetails1/views/ngodetails1_view.dart';
import '../controllers/create_controller.dart';

class CreateView extends GetView<CreateController> {
  CreateView({super.key});

  final List<Color> cardColors = [
    AppColors.orange, // Updated orange
    AppColors.darkBlue,
    AppColors.lightOrange,
    AppColors.lightBlue,
  ];

  final List<Color> cardSelectionColors = [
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

                  // ✅ Navigate based on selection
                  if (index == 0) {
                    // Parent / Guardian -> ParentDetailsView
                    Get.to(() =>  ParentDetailsView(), arguments: {
                      'user_type': index,
                      'user_type_title': titles[index],
                    });
                  } else {
                    // All other types -> Ngodetails1View
                    Get.to(() => Ngodetails1View(), arguments: {
                      'user_type': index,
                      'user_type_title': titles[index],
                    });
                  }
                },
              ),
            );
          },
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
