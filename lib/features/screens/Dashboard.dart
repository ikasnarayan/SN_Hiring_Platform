import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/user_role.dart';
import '../../../core/widgets/common_app_bar.dart';
import '../../../core/widgets/common_drawer.dart';
import '../screens/post_job_page.dart';
import '../screens/UsersPage.dart';
import '../screens/AnalyticsPage.dart';
import '../screens/JobsScreen.dart';
import '../screens/SettingsPage.dart';
import '../screens/PlaceholderPage.dart';

class DashboardScreen extends StatelessWidget {
  final UserRole role;

  const DashboardScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: _getTitle(role)),

      drawer: CommonDrawer(role: role, selectedMenu: "Dashboard"),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
          children: _buildCards(context,role),
        ),
      ),
    );
  }

  String _getTitle(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return "Admin Dashboard";
      case UserRole.recruiter:
        return "Recruiter Dashboard";
      case UserRole.candidate:
        return "Candidate Dashboard";
    }
  }

  List<Widget> _buildCards(BuildContext context, UserRole role) {
    switch (role) {
      case UserRole.admin:
        return [
          _card("Users", Icons.people, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UsersPage()),
            );
          }),
          _card("Jobs", Icons.work, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const JobsScreen(role: UserRole.admin),
              ),
            );
          }),
          _card("Analytics", Icons.bar_chart, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const JobAnalyticsPage(role: UserRole.admin),
              ),
            );
          }),
          _card("Settings", Icons.settings, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SettingsPage(role: UserRole.admin),
              ),
            );
          }),
        ];

      case UserRole.recruiter:
        return [
          _card("Post Job", Icons.add_box, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PostJobPage(role: UserRole.recruiter),
              ),
            );
          }),
          _card("My Jobs", Icons.work, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const PlaceholderPage(title: "Recruiter Dashboard"),
              ),
            );
          }),
          _card("Applications", Icons.group, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "ApplicationsScreen")),
            );
          }),
          _card("Interviews", Icons.video_call, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "InterviewsScreen")),
            );
          }),
        ];

      case UserRole.candidate:
        return [
          _card("Browse Jobs", Icons.search, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "BrowseJobsScreen")),
            );
          }),
          _card("Applied Jobs", Icons.assignment, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "AppliedJobsScreen")),
            );
          }),
          _card("Saved Jobs", Icons.bookmark, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "SavedJobsScreen")),
            );
          }),
          _card("Profile", Icons.person, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlaceholderPage(title: "ProfileScreen")),
            );
          }),
        ];
    }
  }

  Widget _card(String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: AppColors.yellow),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
