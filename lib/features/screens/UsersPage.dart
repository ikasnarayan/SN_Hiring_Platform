import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_drawer.dart';
import '../../../core/widgets/common_app_bar.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  //Sample users data
  List<Map<String, dynamic>> users = [
    {
      "id": 1,
      "name": "Alice Johnson",
      "email": "alice@example.com",
      "role": "Recruiter",
    },
    {
      "id": 2,
      "name": "Bob Smith",
      "email": "bob@example.com",
      "role": "Candidate",
    },
    {
      "id": 3,
      "name": "Charlie Brown",
      "email": "charlie@example.com",
      "role": "Candidate",
    },
  ];

  void editUser(int index) {
    final user = users[index];
    final nameController = TextEditingController(text: user["name"]);
    final emailController = TextEditingController(text: user["email"]);
    final roleController = TextEditingController(text: user["role"]);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit User"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: "Role"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                users[index]["name"] = nameController.text;
                users[index]["email"] = emailController.text;
                users[index]["role"] = roleController.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void deleteUser(int index) {
    setState(() {
      users.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Users"),
      foregroundColor: AppColors.black,
      backgroundColor: AppColors.yellow),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child:SingleChildScrollView(
          scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 20,
          horizontalMargin: 10,
          columns: const [
            DataColumn(
              label: Text("ID", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            DataColumn(
              label: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            DataColumn(
              label: Text(
                "Email",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            DataColumn(
              label: Text(
                "Role",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            DataColumn(
              label: SizedBox(
                width: 120,
                child: Text(
                  "Actions",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
          rows: users.asMap().entries.map((entry) {
            int index = entry.key;
            var user = entry.value;
            return DataRow(
              cells: [
                DataCell(Text(entry.value["id"].toString())),
                DataCell(Text(entry.value["name"])),
                DataCell(Text(entry.value["email"])),
                DataCell(Text(entry.value["role"])),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        tooltip: "Edit User",
                        onPressed: () => editUser(index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        tooltip: "Delete User",
                        onPressed: () => deleteUser(index),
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
    );
  }
}
