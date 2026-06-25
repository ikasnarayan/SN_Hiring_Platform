// import 'package:flutter/material.dart';
// import '../../core/widgets/common_app_bar.dart';
// import '../../core/widgets/common_drawer.dart';
// import '../../core/user_role.dart';
// import 'Dashboard.dart';

// class ManageJobsScreen extends StatefulWidget {
//   const ManageJobsScreen({super.key});

//   @override
//   State<ManageJobsScreen> createState() => _ManageJobsScreenState();
// }

// class _ManageJobsScreenState extends State<ManageJobsScreen> {

//   final TextEditingController searchController =
//       TextEditingController();

//   final TextEditingController companyController =
//       TextEditingController();

//   final TextEditingController roleController =
//       TextEditingController();

//   final TextEditingController typeController =
//       TextEditingController();

//   final TextEditingController locationController =
//       TextEditingController();

//   String selectedStatus = "All";
//   String searchText = "";
//   int currentPage = 0;
//   final int rowsPerPage = 10;

//   List<Map<String, dynamic>> jobs = [
//     {
//       "title": "Senior React Developer",
//       "company": "Tech Corp",
//       "type": "Full Time",
//       "location": "Hyderabad",
//       "status": "Posted",
//     },
//     {
//       "title": "UI/UX Designer",
//       "company": "Design Studio",
//       "type": "Remote",
//       "location": "Bangalore",
//       "status": "Ongoing",
//     },
//     {
//       "title": "Product Manager",
//       "company": "Innovation Labs",
//       "type": "Hybrid",
//       "location": "Chennai",
//       "status": "Completed",
//     },
//     {
//       "title": "Flutter Developer",
//       "company": "ABC Tech",
//       "type": "Full Time",
//       "location": "Pune",
//       "status": "Posted",
//     },
//     {
//       "title": "Backend Developer",
//       "company": "XYZ Solutions",
//       "type": "Remote",
//       "location": "Mumbai",
//       "status": "Ongoing",
//     },
//     {
//       "title": "QA Engineer",
//       "company": "Infosys",
//       "type": "Hybrid",
//       "location": "Hyderabad",
//       "status": "Posted",
//     },
//   ];

//   List<Map<String, dynamic>> get filteredJobs {
//     return jobs.where((job) {
//       final statusMatch =
//           selectedStatus == "All" ||
//           job["status"] == selectedStatus;

//       final searchMatch =
//     job["title"]
//         .toString()
//         .toLowerCase()
//         .contains(searchText.toLowerCase()) ||

//     job["company"]
//         .toString()
//         .toLowerCase()
//         .contains(searchText.toLowerCase());

//       return statusMatch && searchMatch;
//     }).toList();
//   }

//   List<Map<String, dynamic>> get paginatedJobs {
//     int start = currentPage * rowsPerPage;

//     if (start >= filteredJobs.length) {
//       return [];
//     }

//     int end = start + rowsPerPage;

//     if (end > filteredJobs.length) {
//       end = filteredJobs.length;
//     }

//     return filteredJobs.sublist(start, end);
//   }

//   void viewJob(Map<String, dynamic> job) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(job["title"]),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Company: ${job["company"]}"),
//             Text("Type: ${job["type"]}"),
//             Text("Location: ${job["location"]}"),
//             Text("Status: ${job["status"]}"),
//             const SizedBox(height: 20),
//             const Text("Applicants: 45"),
//             const Text("Interview Scheduled: 10"),
//             const Text("Offers Sent: 3"),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }

//   void editJob(int index) {
//     final job = filteredJobs[index];

//     final titleController =
//         TextEditingController(text: job["title"]);

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Edit Job"),
//         content: TextField(
//           controller: titleController,
//           decoration:
//               const InputDecoration(labelText: "Job Title"),
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 job["title"] = titleController.text;
//               });
//               Navigator.pop(context);
//             },
//             child: const Text("Save"),
//           ),
//         ],
//       ),
//     );
//   }


//   @override
//   Widget build(BuildContext context) {
//     int posted =
//         jobs.where((e) => e["status"] == "Posted").length;

//     int ongoing =
//         jobs.where((e) => e["status"] == "Ongoing").length;

//     int completed =
//         jobs.where((e) => e["status"] == "Completed").length;

//     return Scaffold(
//       drawer: const CommonDrawer(
//         role: UserRole.admin,
//         selectedMenu: 'Manage Jobs',
//       ),
//       appBar: const CommonAppBar(
//         title: "Manage Jobs",
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [
//                 IconButton(
//                   icon: Icon(Icons.arrow_back),
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                 ),

//                 const SizedBox(width: 10),

//                 FilterChip(
//                   label: const Text("All"),
//                   selected: selectedStatus == "All",
//                   onSelected: (_) {
//                     setState(() {
//                       selectedStatus = "All";
//                     });
//                   },
//                 ),

//                 const SizedBox(width: 8),

//                 FilterChip(
//                   label: const Text("Posted"),
//                   selected: selectedStatus == "Posted",
//                   onSelected: (_) {
//                     setState(() {
//                       selectedStatus = "Posted";
//                     });
//                   },
//                 ),

//                 const SizedBox(width: 8),

//                 FilterChip(
//                   label: const Text("Ongoing"),
//                   selected: selectedStatus == "Ongoing",
//                   onSelected: (_) {
//                     setState(() {
//                       selectedStatus = "Ongoing";
//                     });
//                   },
//                 ),

//                 const SizedBox(width: 8),

//                 FilterChip(
//                   label: const Text("Completed"),
//                   selected: selectedStatus == "Completed",
//                   onSelected: (_) {
//                     setState(() {
//                       selectedStatus = "Completed";
//                     });
//                   },
//                 ),

//                 const Spacer(),

//                 SizedBox(
//                   width: 500,
//                   height: 45,
//                   child: TextField(
//                     controller: searchController,
//                     onChanged: (value) {
//                       setState(() {
//                         searchText = value;
//                       });
//                     },
//                     decoration: const InputDecoration(
//                       prefixIcon: Icon(Icons.search),
//                       hintText: "Search Jobs",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),

//                 const Spacer(),

//                 Container(
//   padding: const EdgeInsets.symmetric(
//     horizontal: 20,
//     vertical: 12,
//   ),
//   decoration: BoxDecoration(
//     color: Colors.white,
//     borderRadius: BorderRadius.circular(8),
//     border: Border.all(
//       color: Colors.grey,
//       width: 1,
//     ),
//     boxShadow: const [
//       BoxShadow(
//         color: Colors.black12,
//         blurRadius: 4,
//         offset: Offset(0, 2),
//       ),
//     ],
//   ),
//   child: Row(
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       Text(
//         "Total: ${jobs.length}",
//         style: const TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//           fontSize: 15,
//         ),
//       ),
//       const SizedBox(width: 20),

//       Text(
//         "Posted: $posted",
//         style: const TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//           fontSize: 15,
//         ),
//       ),
//       const SizedBox(width: 20),

//       Text(
//         "Ongoing: $ongoing",
//         style: const TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//           fontSize: 15,
//         ),
//       ),
//       const SizedBox(width: 20),

//       Text(
//         "Completed: $completed",
//         style: const TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//           fontSize: 15,
//         ),
//       ),
//     ],
//   ),
// ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: SizedBox(
//                 width: MediaQuery.of(context).size.width,
//                 child: DataTable(
//                   columnSpacing: 80,
//                   horizontalMargin: 20,
//                   headingRowHeight: 60,
//                   dataRowMinHeight: 70,
//                   dataRowMaxHeight: 80,
//                   columns: const [
//                     DataColumn(
//                       label: Text(
//                         "S.No",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Company",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Role",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Applied",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Interviews",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Offers",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                     DataColumn(
//                       label: Text(
//                         "Action",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                   rows: paginatedJobs.asMap().entries.map((entry) {
//                     int index = entry.key;
//                     var job = entry.value;

//                     return DataRow(
//                       cells: [
//                         DataCell(
//                           Text(
//                             "${index + 1}",
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           SizedBox(
//                             width: 220,
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const SizedBox(width: 8),
//                                 const SizedBox(width: 10),
//                                 Text(
//                                   job["company"],
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 18,
//                                   ),
//                                 ),
//                                 Text(
//                                   "${job["type"]} • ${job["location"]}",
//                                   style: const TextStyle(
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         DataCell(
//                           SizedBox(
//                             width: 220,
//                             child: Text(
//                               job["title"],
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                           ),
//                         ),
//                         const DataCell(Text("45")),
//                         const DataCell(Text("10")),
//                         const DataCell(Text("3")),
//                         DataCell(
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.visibility,
//                                   color: Colors.blue,
//                                 ),
//                                 onPressed: () => viewJob(job),
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.edit,
//                                   color: Colors.orange,
//                                 ),
//                                 onPressed: () {},
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.delete,
//                                   color: Colors.red,
//                                 ),
//                                 onPressed: () {},
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 ElevatedButton(
//                   onPressed: currentPage > 0
//                       ? () {
//                           setState(() {
//                             currentPage--;
//                           });
//                         }
//                       : null,
//                   child: const Text("Previous"),
//                 ),

//                 const SizedBox(width: 15),

//                 Text(
//                   "Page ${currentPage + 1}",
//                 ),

//                 const SizedBox(width: 15),

//                 ElevatedButton(
//                   onPressed:
//                       ((currentPage + 1) * rowsPerPage) <
//                               filteredJobs.length
//                           ? () {
//                               setState(() {
//                                 currentPage++;
//                               });
//                             }
//                           : null,
//                   child: const Text("Next"),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// Widget statCard(
//   IconData icon,
//   String count,
//   String title,
// ) {
//   return Container(
//     height: 120,
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(15),
//       boxShadow: const [
//         BoxShadow(
//           color: Colors.black12,
//           blurRadius: 6,
//           offset: Offset(0, 2),
//         ),
//       ],
//     ),
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(
//           icon,
//           size: 30,
//           color: Colors.white,
//         ),

//         const SizedBox(height: 8),

//         Text(
//           count,
//           style: const TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ),

//         const SizedBox(height: 4),

//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 15,
//           ),
//         ),
//       ],
//     ),
//   );
// }