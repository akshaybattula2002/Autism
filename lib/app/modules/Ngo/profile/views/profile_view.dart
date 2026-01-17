import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/profile_controller.dart';


import 'package:flutter_secure_storage/flutter_secure_storage.dart';


class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const CustomDrawer(),
      appBar: const CustomAppBar(
        title: 'Profile',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          final List<_ProfileItem> profileItems = [
            _ProfileItem("Update Profile", Icons.info_outline, AppColors.orange),
            _ProfileItem("Business", Icons.business_center, AppColors.darkBlue),
            if (!controller.hasParentId.value)
              _ProfileItem("Branch", Icons.location_city, AppColors.lightOrange),
            _ProfileItem("My Contact", Icons.contact_phone, AppColors.lightBlue),
            _ProfileItem("Social Media", Icons.share, AppColors.orange),
          ];

          return ListView.separated(
            itemCount: profileItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final item = profileItems[index];
              return _ProfileCard(
                item: item,
                onTap: () async {
                  if (item.title == "Update Profile") {
                    if (controller.hasParentId.value) {
                      // ✅ Read branchId from secure storage
                      const storage = FlutterSecureStorage();
                      final branchId = await storage.read(key: 'branch_id');

                      // ✅ Navigate to Branch Details Screen with arguments
                      Get.toNamed(
                        Routes.BRANCH_DETAILS_SCREEN,
                        arguments: branchId.toString(),

                      );
                    } else {
                      Get.toNamed(Routes.MY_PROFILE);
                    }
                  } else if (item.title == "Branch") {
                    Get.toNamed(Routes.BRANCH_SCREEN);
                  } else if (item.title == "My Contact") {
                    Get.toNamed(Routes.MY_CONTACT);
                  } else if (item.title == "Social Media") {
                    Get.toNamed(Routes.SOCIAL_MEDIA);
                  } else {
                    Get.snackbar(
                      'Coming Soon',
                      '${item.title} page is under development.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
              );
            },
          );
        }),
      ),
    );
  }
}

class _ProfileItem {
  final String title;
  final IconData icon;
  final Color color;

  _ProfileItem(this.title, this.icon, this.color);
}

class _ProfileCard extends StatefulWidget {
  final _ProfileItem item;
  final VoidCallback onTap;

  const _ProfileCard({
    required this.item,
    required this.onTap,
    super.key,
  });

  @override
  State<_ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<_ProfileCard> {
  bool _isTapped = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.item.color;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isTapped = true),
      onTapCancel: () => setState(() => _isTapped = false),
      onTapUp: (_) {
        setState(() => _isTapped = false);
        widget.onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 90,
        decoration: BoxDecoration(
          // color: AppColors.white,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: _isTapped ? color.withOpacity(0.9) : Colors.transparent,
            width: _isTapped ? 3 : 1.2,
          ),
          boxShadow: _isTapped
              ? [
            BoxShadow(
              color: color.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ]
              : [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // 🔹 Left curved color section (same style as CreateView)
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 90,
              width: 95,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(50),
                  bottomLeft: Radius.circular(50),
                ),
              ),
              child: Icon(
                widget.item.icon,
                color: color,
                size: 34,
              ),
            ),

            // 🔹 Main card body
            Positioned(
              left: 80,
              right: 0,
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        widget.item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: AppColors.white,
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


