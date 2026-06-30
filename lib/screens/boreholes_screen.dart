import 'package:flutter/material.dart';

class BoreholesScreen extends StatefulWidget {
  final int projectId;
  final String projectName;

  const BoreholesScreen({
    super.key,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<BoreholesScreen> createState() => _BoreholesScreenState();
}

class _BoreholesScreenState extends State<BoreholesScreen> {
  List<String> boreholes = [];

  void addBorehole() {
    setState(() {
      boreholes.add("BH-${(boreholes.length + 1).toString().padLeft(2, '0')}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.projectName)),
      floatingActionButton: FloatingActionButton(
        onPressed: addBorehole,
        child: const Icon(Icons.add),
      ),
      body: boreholes.isEmpty
          ? const Center(
              child: Text("No Boreholes Yet", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: boreholes.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(boreholes[index]),
                    subtitle: const Text("Tap to open"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }
}
