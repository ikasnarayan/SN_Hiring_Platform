import 'package:flutter/material.dart';
import '/core/theme/app_colors.dart';

class JobDetailsPage extends StatelessWidget {
  final Map<String, dynamic> job;

  const JobDetailsPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job['job_title'] ?? 'Job Details'),
        backgroundColor: AppColors.yellow,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            _buildDetail("Job Title", job['job_title']),
            _buildDetail("Company", job['company_name']),
            _buildDetail("Location", job['city']),
            _buildDetail("Experience Level", job['experience_level']),
            _buildDetail("Description", job['description']),
            _buildDetail("Salary", job['salary']),
            _buildDetail("Posted On", job['created_at']),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(String label, dynamic value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value?.toString() ?? 'N/A'),
      ),
    );
  }
}
