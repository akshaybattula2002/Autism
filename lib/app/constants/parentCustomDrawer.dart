import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'appColors.dart';

class ParentCustomDrawer extends StatefulWidget {
  const ParentCustomDrawer({super.key});

  @override
  State<ParentCustomDrawer> createState() => _ParentCustomDrawerState();
}

class _ParentCustomDrawerState extends State<ParentCustomDrawer> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  @override
  Widget build(BuildContext context) {
    final String currentRoute = Get.currentRoute;

    void navigateTo(String route) {
      if (currentRoute != route) {
        Get.back(); // Close drawer
        Get.offNamed(route);
      } else {
        Get.back(); // Just close drawer if already on the page
      }
    }

    Widget buildMenuItem({
      required IconData icon,
      required String title,
      required String route,
    }) {
      final bool isSelected = currentRoute == route;
      return InkWell(
        onTap: () => navigateTo(route),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.shade50 : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: isSelected ? Colors.black : Colors.black),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.black : Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Drawer(
      child: Column(
        children: [
          _buildDrawerHeader(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const SizedBox(height: 8),

                // Parent dashboard menu items
                buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Dashboard',
                  route: '/parent-dashboard',
                ),
                buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Profile',
                  route: '/parent-profile',
                ),
                buildMenuItem(
                  icon: Icons.assignment_outlined,
                  title: 'Assessment',
                  route: '/child-assessmentpage',
                ),
                buildMenuItem(
                  icon: Icons.insert_chart_outlined,
                  title: 'Reports',
                  route: '/parent-reports',
                ),
                buildMenuItem(
                  icon: Icons.calendar_today_outlined,
                  title: 'Appointment Details',
                  route: '/parent-appointment-details',
                ),
                buildMenuItem(
                  icon: Icons.message_outlined,
                  title: 'Message Center',
                  route: '/parent-message-center',
                ),
                buildMenuItem(
                  icon: Icons.search_outlined,
                  title: 'Search',
                  route: '/parent-search-screen',
                ),
                buildMenuItem(
                  icon: Icons.people_outline,
                  title: 'My Network',
                  route: '/parent-my-network',
                ),

                const SizedBox(height: 12),
                Divider(color: Colors.grey.shade300, thickness: 1),
                const SizedBox(height: 12),

                // Logout button
                InkWell(
                  onTap: () async {
                    await secureStorage.deleteAll();
                    Get.offAllNamed('/login-screen');
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.exit_to_app, color: Colors.red),
                        const SizedBox(width: 16),
                        Text(
                          'Sign Out',
                          style: TextStyle(
                            color: Colors.red.shade500,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.white, AppColors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const DrawerHeader(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Menu',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
