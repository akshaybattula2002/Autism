import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_DashboardItem> dashboardItems = [
      _DashboardItem("Profile", Icons.person_outline, AppColors.orange),
      _DashboardItem("Campaign", Icons.campaign_outlined, AppColors.darkBlue),
      _DashboardItem("Message Center", Icons.message_outlined, AppColors.lightOrange),
      _DashboardItem("Search", Icons.search_outlined, AppColors.lightBlue),
      _DashboardItem("Post a Job / Assignment", Icons.work_outline, AppColors.orange),
      _DashboardItem("The Network", Icons.public_outlined, AppColors.darkBlue),
    ];

    // ✅ Wrap Scaffold with Obx — safe and does not break PreferredSizeWidget
    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: CustomAppBar(
          title: 'Hello! ${controller.userName.value.isNotEmpty ? controller.userName.value : 'User'}',
        ),
        drawer: const CustomDrawer(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.separated(
            itemCount: dashboardItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              final item = dashboardItems[index];
              return _DashboardRowCard(
                item: item,
                onTap: () => controller.onDashboardItemTap(item.title),
              );
            },
          ),
        ),
      );
    });
  }
}

class _DashboardItem {
  final String title;
  final IconData icon;
  final Color color;

  _DashboardItem(this.title, this.icon, this.color);
}

class _DashboardRowCard extends StatelessWidget {
  final _DashboardItem item;
  final VoidCallback onTap;

  const _DashboardRowCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 80,
            width: 100,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.15),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                bottomLeft: Radius.circular(40),
              ),
            ),
            child: Icon(item.icon, color: item.color, size: 38),
          ),
          Positioned(
            left: 80,
            child: Container(
              height: 65,
              width: MediaQuery.of(context).size.width * 0.7,
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: item.color.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                item.title,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
