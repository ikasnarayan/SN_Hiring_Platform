import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '/core/widgets/common_app_bar.dart';
import '/core/widgets/common_drawer.dart';
import '/core/theme/app_colors.dart';
import '../../../core/user_role.dart';
import 'post_job_page.dart';
import 'job_details_page.dart';

class ManageJobs extends StatefulWidget {
  final UserRole role;

  const ManageJobs({super.key, required this.role});

  @override
  State<ManageJobs> createState() => _ManageJobsState();
}

class _ManageJobsState extends State<ManageJobs> {
  final supabase = Supabase.instance.client;
  final ScrollController _horizontalController = ScrollController();
  final ScrollController _verticalController = ScrollController();

  List<Map<String, dynamic>> jobs = [];
  List<Map<String, dynamic>> filteredJobs = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchJobs();
  }

  @override
  void dispose() {
    _horizontalController.dispose();
    _verticalController.dispose();
    super.dispose();
  }

  Future<void> fetchJobs() async {
    try {
      final response = await supabase.from('jobs').select();

      setState(() {
        jobs = List<Map<String, dynamic>>.from(response);
        filteredJobs = jobs;
        isLoading = false;
      });

      if (jobs.isNotEmpty) {
        debugPrint("First Job => ${jobs.first}");
      }
    } catch (e) {
      debugPrint("Error: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  void searchJobs(String value) {
    setState(() {
      filteredJobs = jobs.where((job) {
        return job.values.join(' ').toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: "Manage Jobs"),
      drawer: CommonDrawer(role: widget.role, selectedMenu: "Manage Jobs"),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// Add Job
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: AppColors.white,
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PostJobPage(role: widget.role),
                    ),
                  );

                  fetchJobs();
                },
                icon: const Icon(Icons.add),
                label: const Text("Add Job"),
              ),
            ),

            const SizedBox(height: 20),

            /// Search
            TextField(
              onChanged: searchJobs,
              decoration: InputDecoration(
                hintText: "Search jobs...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Scrollbar(
                      controller: _verticalController,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: _horizontalController,
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          controller: _verticalController,
                          scrollDirection: Axis.vertical,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minWidth: MediaQuery.of(context).size.width,
                              minHeight: MediaQuery.of(context).size.height,
                            ),
                            child: DataTable(
                              columnSpacing: 40,
                              headingRowHeight: 60,
                              dataRowMinHeight: 60,
                              dataRowMaxHeight: 60,
                              headingRowColor: MaterialStateProperty.all(
                                AppColors.yellow,
                              ),
                              columns: const [
                                DataColumn(label: Text("Job Title")),
                                DataColumn(label: Text("Company")),
                                DataColumn(label: Text("Location")),
                                DataColumn(label: Text("Job Type")),
                                DataColumn(label: Text("Actions")),
                              ],
                              rows: filteredJobs.map((job) {
                                return DataRow(
                                  cells: [
                                    DataCell(Text(job['job_title'] ?? '')),
                                    DataCell(Text(job['company_name'] ?? '')),
                                    DataCell(Text(job['city'] ?? '')),
                                    DataCell(
                                      Text(job['experience_level'] ?? ''),
                                    ),
                                    DataCell(
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.visibility,
                                              color: Colors.green,
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      JobDetailsPage(job: job),
                                                ),
                                              );
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.edit,
                                              color: AppColors.blue,
                                            ),
                                            onPressed: () async {
                                              await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) => PostJobPage(
                                                    role: widget.role,
                                                    job: job,
                                                  ),
                                                ),
                                              );
                                              fetchJobs();
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                            onPressed: () async {
                                              await supabase
                                                  .from('jobs')
                                                  .delete()
                                                  .eq('id', job['id']);
                                              fetchJobs();
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
