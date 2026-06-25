import 'package:flutter/material.dart';
import '../../../core/user_role.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/common_drawer.dart';
import 'post_job_page.dart';
import 'manage_jobs.dart';

class JobsScreen extends StatelessWidget {
  final UserRole role;

  const JobsScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: "Jobs"),
      drawer: CommonDrawer(role: role, selectedMenu: "Jobs"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2, // two cards side by side
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _card(
              context,
              "Post Job",
              Icons.add_box,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PostJobPage(role: UserRole.admin),
                ),
              ),
            ),
            _card(
              context,
              "Manage Jobs",
              Icons.work,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ManageJobs(role: UserRole.admin),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Colors.amber),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
