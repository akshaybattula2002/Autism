import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/parent_guardian_controller.dart';

class ParentGuardianView extends GetView<ParentGuardianController> {
  const ParentGuardianView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Parent / Guardian',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final guardians = controller.guardians;

        if (guardians.isEmpty) {
          return Center(
            child: Text(
              'No guardians added yet',
              style: TextStyle(
                color: AppColors.darkBlue.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: guardians.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final guardian = guardians[index];
            return GuardianCard(
              name: guardian.userName, // Assuming userName is the guardian's name
              relation: guardian.profession, // Assuming profession is relation
              phone: guardian.phone,
              onTap: () {
                // Passing id and userId to the next page using a map
                Get.toNamed(
                  Routes.PARENT_GUARDIAN_DETAILS,
                  arguments: {
                    'id': guardian.id, // Assuming you have an `id` property on your guardian object
                    'guardian': guardian, // Optionally, if you still need the full guardian object
                  },
                )?.then((_) {
                  // After returning from the details page, fetch the updated guardian list
                  controller.fetchGuardians(); // Ensure this method reloads the list
                });
              },

            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.addNewBranch,
        backgroundColor: AppColors.orange,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Guardian",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// GuardianCard widget
class GuardianCard extends StatelessWidget {
  final String name;
  final String relation;
  final String phone;
  final VoidCallback onTap;

  const GuardianCard({
    super.key,
    required this.name,
    required this.relation,
    required this.phone,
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
                      Icon(Icons.people_outline,
                          size: 16, color: AppColors.darkBlue.withOpacity(0.7)),
                      const SizedBox(width: 6),
                      Text(
                        relation,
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
                      Icon(Icons.phone_outlined,
                          size: 16, color: AppColors.orange.withOpacity(0.8)),
                      const SizedBox(width: 6),
                      Text(
                        phone,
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
