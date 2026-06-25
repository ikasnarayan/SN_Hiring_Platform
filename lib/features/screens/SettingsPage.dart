import 'package:flutter/material.dart';
import '../../../core/user_role.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/common_drawer.dart';
import '../../../core/theme/app_colors.dart';

class SettingsPage extends StatefulWidget {
  final UserRole role;
  const SettingsPage({super.key, required this.role});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: "Settings"),
      drawer: CommonDrawer(role: widget.role, selectedMenu: "Settings"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "General Settings",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Dark Mode Toggle
            SwitchListTile(
              title: const Text("Enable Dark Mode"),
              value: darkMode,
              activeColor: AppColors.yellow,
              onChanged: (val) => setState(() => darkMode = val),
            ),

            // Notifications Toggle
            SwitchListTile(
              title: const Text("Enable Notifications"),
              value: notificationsEnabled,
              activeColor: AppColors.yellow,
              onChanged: (val) => setState(() => notificationsEnabled = val),
            ),

            const Divider(height: 30),

            // Role-specific sections
            if (widget.role == UserRole.admin) ...[
              const Text(
                "Admin Settings",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.people, color: Colors.blue),
                title: const Text("Manage Users"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Manage Users tapped")),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.bar_chart, color: Colors.green),
                title: const Text("View Analytics"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("View Analytics tapped")),
                  );
                },
              ),
            ] else if (widget.role == UserRole.recruiter) ...[
              const Text(
                "Recruiter Settings",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.work, color: Colors.orange),
                title: const Text("Job Preferences"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Job Preferences tapped")),
                  );
                },
              ),
            ] else if (widget.role == UserRole.candidate) ...[
              const Text(
                "Candidate Settings",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.person, color: Colors.purple),
                title: const Text("Profile Settings"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Profile Settings tapped")),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.search, color: Colors.teal),
                title: const Text("Job Search Preferences"),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Job Search Preferences tapped"),
                    ),
                  );
                },
              ),
            ],

            const Divider(height: 30),

            // Account Section
            const Text(
              "Account Settings",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.lock, color: Colors.blue),
              title: const Text("Change Password"),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Change Password tapped")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Logout tapped")));
              },
            ),
          ],
        ),
      ),
    );
  }
}
