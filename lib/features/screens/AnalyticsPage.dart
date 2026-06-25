import 'package:flutter/material.dart';
import '../../../core/user_role.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/common_drawer.dart';
import '../../../core/theme/app_colors.dart';

class JobAnalyticsPage extends StatelessWidget {
  final UserRole role;

  const JobAnalyticsPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    // Mock stats for now — replace with Supabase queries later
    final int totalJobs = 120;
    final int postedJobs = 45;
    final int ongoingJobs = 50;
    final int completedJobs = 25;

    return Scaffold(
      appBar: const CommonAppBar(title: "Job Analytics"),
      drawer: CommonDrawer(role: role, selectedMenu: "Job Analytics"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _statCard("Total Jobs", totalJobs, Icons.work, Colors.blue),
            _statCard("Posted Jobs", postedJobs, Icons.post_add, Colors.green),
            _statCard(
              "Ongoing Jobs",
              ongoingJobs,
              Icons.timelapse,
              Colors.orange,
            ),
            _statCard(
              "Completed Jobs",
              completedJobs,
              Icons.check_circle,
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, int count, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              count.toString(),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
