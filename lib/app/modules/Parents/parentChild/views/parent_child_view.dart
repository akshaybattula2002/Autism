import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/parent_child_controller.dart';

class ParentChildView extends GetView<ParentChildController> {
  const ParentChildView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Children',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final children = controller.children;

        if (children.isEmpty) {
          return Center(
            child: Text(
              'No children added yet',
              style: TextStyle(
                color: AppColors.darkBlue.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: children.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final child = children[index];
            return ChildCard(
              name: child.name ?? 'Unknown',
              age: child.dob ?? 'N/A',
              gender: child.gender ?? 'N/A',
              onTap: () {
                Get.toNamed(Routes.PARENT_CHILD_DETAILS,
                    arguments: {"child_id": child.id})?.then((_) {
                  controller.fetchChildrenList();
                });

              },
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.addNewChild,
        backgroundColor: AppColors.orange,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Child",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// ChildCard widget
class ChildCard extends StatelessWidget {
  final String name;
  final String age;
  final String gender;
  final VoidCallback onTap;

  const ChildCard({
    super.key,
    required this.name,
    required this.age,
    required this.gender,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.lightBlue.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkBlue.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // CircleAvatar(
            //   radius: 22,
            //   backgroundColor: AppColors.lightBlue.withOpacity(0.2),
            //   child: Icon(
            //     Icons.child_care,
            //     color: AppColors.lightBlue,
            //     size: 22,
            //   ),
            // ),
            // const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.cake_outlined,
                          size: 16, color: AppColors.darkBlue.withOpacity(0.7)),
                      const SizedBox(width: 6),
                      Text(
                        "DOB: $age",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.darkBlue.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.school_outlined,
                          size: 16, color: AppColors.orange.withOpacity(0.8)),
                      const SizedBox(width: 6),
                      Text(
                        "Gender: $gender",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.darkBlue.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: AppColors.lightBlue.withOpacity(0.7),
            ),
          ],
        ),
      ),
    );
  }
}
