import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../generalScreen/controllers/general_screen_controller.dart';
import '../../../../routes/app_pages.dart';

class GeneralScreenView extends GetView<GeneralScreenController> {
  const GeneralScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_GeneralItem> generalItems = [
      _GeneralItem("Update Profile", Icons.edit_outlined, AppColors.darkBlue),
      // _GeneralItem("Change Password", Icons.lock_outline, AppColors.orange),
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'General Settings',
        showDrawerIcon: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: generalItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = generalItems[index];
            return _GeneralCard(
              item: item,
              onTap: () {
                if (item.title == "Update Profile") {
                  Get.toNamed(Routes.UPDATE_PROFILE);
                } else if (item.title == "Change Password") {
                  Get.toNamed(Routes.CHANGE_PASSWORD);
                }
              },
            );
          },
        ),
      ),
    );
  }
}

class _GeneralItem {
  final String title;
  final IconData icon;
  final Color color;

  _GeneralItem(this.title, this.icon, this.color);
}

class _GeneralCard extends StatefulWidget {
  final _GeneralItem item;
  final VoidCallback onTap;

  const _GeneralCard({required this.item, required this.onTap, super.key});

  @override
  State<_GeneralCard> createState() => _GeneralCardState();
}

class _GeneralCardState extends State<_GeneralCard> {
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
              color: color.withOpacity(0.4),
              blurRadius: 18,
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
            // 🔹 Left curved icon section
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

            // 🔹 Main body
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
