import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/project_model.dart';

class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final nameController = TextEditingController();
  final clientController = TextEditingController();
  final locationController = TextEditingController();
  final dbHelper = DatabaseHelper();

  String status = "Ongoing";

  void saveProject() async {
    if (nameController.text.isEmpty ||
        clientController.text.isEmpty ||
        locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all fields.")),
      );
      return;
    }

    Project project = Project(
      name: nameController.text,
      client: clientController.text,
      location: locationController.text,
      status: status,
    );

    await dbHelper.insertProject(project);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Project Saved to Database")));

    // Clear the form
    nameController.clear();
    clientController.clear();
    locationController.clear();

    // Reset the dropdown
    setState(() {
      status = "Ongoing";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Project")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Project Name"),
            ),
            TextField(
              controller: clientController,
              decoration: const InputDecoration(labelText: "Client"),
            ),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: status,
              items: const [
                DropdownMenuItem(value: "Ongoing", child: Text("Ongoing")),
                DropdownMenuItem(value: "Completed", child: Text("Completed")),
              ],
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
              decoration: const InputDecoration(labelText: "Status"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveProject,
              child: const Text("Save Project"),
            ),
          ],
        ),
      ),
    );
  }
}
