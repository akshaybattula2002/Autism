import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/branch_screen_controller.dart';

class BranchScreenView extends GetView<BranchScreenController> {
  const BranchScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Branches',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              style: TextStyle(
                color: AppColors.orange,
                fontSize: 16,
              ),
            ),
          );
        }

        final branches = controller.branches;

        if (branches.isEmpty) {
          return Center(
            child: Text(
              'No branches added yet',
              style: TextStyle(
                color: AppColors.darkBlue.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: branches.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final branch = branches[index];
            return BranchCard(
              branchName: branch.branchLocation,
              contactPerson: branch.contactPerson,
              mobile: branch.branchMobile ?? 'N/A',
              onTap: () {
                controller.openBranchDetails(branch.id.toString()); // Use new method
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
          "Add Branch",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// BranchCard widget
class BranchCard extends StatefulWidget {
  final String branchName;
  final String contactPerson;
  final String mobile;
  final VoidCallback onTap;

  const BranchCard({
    super.key,
    required this.branchName,
    required this.contactPerson,
    required this.mobile,
    required this.onTap,
  });

  @override
  State<BranchCard> createState() => _BranchCardState();
}

class _BranchCardState extends State<BranchCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: widget.onTap,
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
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.lightBlue.withOpacity(0.2),
              child: Icon(
                Icons.business,
                color: AppColors.lightBlue,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.branchName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.person_outline,
                          size: 16, color: AppColors.darkBlue.withOpacity(0.7)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          widget.contactPerson,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.darkBlue.withOpacity(0.8),
                          ),
                          overflow: TextOverflow.ellipsis,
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
                        widget.mobile,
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
