import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/parentCustomDrawer.dart';
import '../controllers/parent_dashboard_controller.dart';

class ParentDashboardView extends GetView<ParentDashboardController> {
  const ParentDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_ParentDashboardItem> dashboardItems = [
      _ParentDashboardItem("Profile", Icons.person_outline, AppColors.orange, '/parent-profile'),
      _ParentDashboardItem("Assessment", Icons.assignment_outlined, AppColors.darkBlue, '/child-assessmentpage'),
      _ParentDashboardItem("Reports", Icons.insert_chart_outlined, AppColors.lightOrange, '/parent-reports'),
      _ParentDashboardItem("Appointment Details", Icons.calendar_today_outlined, AppColors.lightBlue, '/parent-appointment-details'),
      _ParentDashboardItem("Message Center", Icons.message_outlined, AppColors.orange, '/parent-message-center'),
      _ParentDashboardItem("Search", Icons.search_outlined, AppColors.darkBlue, '/parent-search-screen'),
      _ParentDashboardItem("My Network", Icons.people_outline, AppColors.lightOrange, '/parent-my-network'),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: const CustomAppBar(title: "Welcome, Parent!"),
      drawer: const ParentCustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: dashboardItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 20),
          itemBuilder: (context, index) {
            final item = dashboardItems[index];
            return _ParentDashboardRowCard(
              item: item,
              onTap: () => Get.toNamed(item.route), // Navigate on tap
            );
          },
        ),
      ),
    );
  }
}

class _ParentDashboardItem {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  _ParentDashboardItem(this.title, this.icon, this.color, this.route);
}

class _ParentDashboardRowCard extends StatelessWidget {
  final _ParentDashboardItem item;
  final VoidCallback onTap;

  const _ParentDashboardRowCard({required this.item, required this.onTap});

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
