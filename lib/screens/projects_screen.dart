import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/project_model.dart';
import 'add_project_screen.dart';
import 'boreholes_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final DatabaseHelper dbHelper = DatabaseHelper();
  List<Project> projects = [];

  @override
  void initState() {
    super.initState();
    loadProjects();
  }

  Future<void> loadProjects() async {
    final data = await dbHelper.getProjects();
    setState(() {
      projects = data;
    });
  }

  Future<void> deleteProject(int id) async {
    await dbHelper.deleteProject(id);
    loadProjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Projects")),
      body: projects.isEmpty
          ? const Center(child: Text("No projects found."))
          : ListView.builder(
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                 onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BoreholesScreen(
        projectId: project.id!,
projectName: project.name,
      ),
    ),
  );
},
                    subtitle: Text(
                      "Client: ${project.client}\n"
                      "Location: ${project.location}\n"
                      "Status: ${project.status}",
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        deleteProject(project.id!);
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddProjectScreen()),
          );

          loadProjects();
        },
      ),
    );
  }
}