import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/cunsultantCustomDrawer.dart';
import '../controllers/consultant_dashboard_controller.dart';
import '../../../../constants/appColors.dart'; // make sure this exists
import '../../../../constants/customAppbar.dart'; // optional, or use AppBar

class ConsultantDashboardView extends GetView<ConsultantDashboardController> {
  const ConsultantDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConsultantDashboardController());

    final List<_ConsultantDashboardItem> dashboardItems = [
      _ConsultantDashboardItem("Profile", Icons.person_outline, AppColors.orange, '/consultant-profile'),
      _ConsultantDashboardItem("Assessment", Icons.assignment_outlined, AppColors.darkBlue, '/child-assessmentpage'), // updated
      _ConsultantDashboardItem("Schedule", Icons.calendar_today_outlined, AppColors.lightBlue, '/consultant-schedule'),
      _ConsultantDashboardItem("Reports", Icons.insert_chart_outlined, AppColors.lightOrange, '/consultant-reports'),
      _ConsultantDashboardItem("Messages", Icons.message_outlined, AppColors.orange, '/consultant-messages'),
      _ConsultantDashboardItem("Resources", Icons.book_outlined, AppColors.darkBlue, '/consultant-resources'),
      _ConsultantDashboardItem("Settings", Icons.settings_outlined, AppColors.lightOrange, '/consultant-settings'),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: const CustomAppBar(title: "Welcome, Consultant!"),
      drawer: const ConsultantCustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: dashboardItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 20),
          itemBuilder: (context, index) {
            final item = dashboardItems[index];
            return _ConsultantDashboardRowCard(
              item: item,
              onTap: () => controller.onConsultantDashboardItemTap(item.title),
            );
          },
        ),
      ),
    );
  }
}

class _ConsultantDashboardItem {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  _ConsultantDashboardItem(this.title, this.icon, this.color, this.route);
}

class _ConsultantDashboardRowCard extends StatelessWidget {
  final _ConsultantDashboardItem item;
  final VoidCallback onTap;

  const _ConsultantDashboardRowCard({required this.item, required this.onTap});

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
