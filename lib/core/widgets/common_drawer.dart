import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/auth_screens/login_screen.dart';
import '../../features/screens/Dashboard.dart';
import '../../features/screens/post_job_page.dart';
import '../theme/app_colors.dart';
import '../user_role.dart';
import '../../features/screens/Manage_jobs.dart';

class CommonDrawer extends StatelessWidget {
  final UserRole role;
  final String selectedMenu;

  const CommonDrawer({
    super.key,
    required this.role,
    required this.selectedMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColors.white),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Image.asset(
                  'assets/images/logo.png', // your logo path
                  height: 60,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),

          _menuItem(
            Icons.dashboard,
            "Dashboard",
            selected: selectedMenu == "Dashboard",
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => DashboardScreen(role: role),
                ),
              );
            },
          ),
          if (role == UserRole.admin) ...[
            _menuItem(Icons.people, "Manage Users"),
            // onTap: () {Navigator.push(context,MaterialPageRoute(builder: (context) => ManageUsersPage()),);},),
            _menuItem(
              Icons.add_box,
              "Post Job",
              selected: selectedMenu == "Post Job",
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostJobPage(role: role),
                  ),
                );
              },
            ),
            _menuItem(
              Icons.work,
              "Manage Jobs",
              selected: selectedMenu == "Manage Jobs",
              onTap: () {
                Navigator.pop(context);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ManageJobs(role: role),
                  ),
                );
              },
            ),
            _menuItem(Icons.analytics, "Analytics"),
          ],

          if (role == UserRole.recruiter) ...[
            _menuItem(
              Icons.add_box,
              "Post Job",
              selected: selectedMenu == "Post Job",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostJobPage(role: role),
                  ),
                );
              },
            ),
            _menuItem(Icons.list_alt, "My Jobs"),
            _menuItem(Icons.groups, "Applications"),
          ],

          if (role == UserRole.candidate) ...[
            _menuItem(Icons.search, "Browse Jobs"),
            _menuItem(Icons.assignment_turned_in, "Applied Jobs"),
            _menuItem(Icons.person, "Profile"),
          ],
          _menuItem(Icons.settings, "Settings"),
          _menuItem(
            Icons.logout,
            "Logout",
            iconColor: Colors.red,
            onTap: () async {
              await Supabase.instance.client.auth.signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title, {
    Color? iconColor,
    bool selected = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? (selected ? AppColors.white : Colors.black),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? AppColors.black : Colors.black,
          fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedTileColor: AppColors.yellow.withOpacity(0.18),
      selectedColor: AppColors.yellow,
      onTap: onTap,
    );
  }
}
