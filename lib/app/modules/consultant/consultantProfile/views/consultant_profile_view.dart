import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/cunsultantCustomDrawer.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/consultant_profile_controller.dart';

class ConsultantProfileView extends GetView<ConsultantProfileController> {
  const ConsultantProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_ConsultantProfileItem> consultantProfileItems = [
      _ConsultantProfileItem("Update Profile", Icons.info_outline, AppColors.orange),
      // _ConsultantProfileItem("Assessment", Icons.assignment, AppColors.lightBlue),
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const ConsultantCustomDrawer(),
      appBar: const CustomAppBar(
        title: 'Consultant Profile',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: consultantProfileItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = consultantProfileItems[index];
            return _ConsultantProfileCard(
              item: item,
              onTap: () {
                if (item.title == "Update Profile") {
                  Get.toNamed(Routes.CONSULTANT_UPDATE_PROFILE); // navigate to update profile
                } else if (item.title == "Assessment") {
                  // Get.toNamed(Routes.CONSULTANT_ASSESSMENT); // navigate to assessment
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
        ),
      ),
    );
  }
}

class _ConsultantProfileItem {
  final String title;
  final IconData icon;
  final Color color;

  _ConsultantProfileItem(this.title, this.icon, this.color);
}

class _ConsultantProfileCard extends StatefulWidget {
  final _ConsultantProfileItem item;
  final VoidCallback onTap;

  const _ConsultantProfileCard({
    required this.item,
    required this.onTap,
    super.key,
  });

  @override
  State<_ConsultantProfileCard> createState() => _ConsultantProfileCardState();
}

class _ConsultantProfileCardState extends State<_ConsultantProfileCard> {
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
