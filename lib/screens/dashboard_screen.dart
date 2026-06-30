import 'package:flutter/material.dart';
import 'add_project_screen.dart';
import 'projects_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget buildCard(
    IconData icon,
    String title,
    Color color,
    BuildContext context,
  ) {
    return Card(
      elevation: 5,
      child: InkWell(
        onTap: () {
          if (title == "Projects") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProjectsScreen()),
            );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("$title clicked")));
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ERT SoilTest Pro"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            buildCard(Icons.folder, "Projects", Colors.blue, context),
            buildCard(Icons.location_on, "Boreholes", Colors.green, context),
            buildCard(Icons.science, "SPT Test", Colors.orange, context),
            buildCard(Icons.inventory, "Equipment", Colors.red, context),
            buildCard(Icons.people, "Attendance", Colors.purple, context),
            buildCard(Icons.description, "Reports", Colors.teal, context),
          ],
        ),
      ),
    );
  }
}
