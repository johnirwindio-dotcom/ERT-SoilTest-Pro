import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/project_model.dart';

class DatabaseHelper {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'soiltest.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Projects table
        await db.execute('''
          CREATE TABLE projects(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            client TEXT,
            location TEXT,
            status TEXT
          )
        ''');

        // Boreholes table
        await db.execute('''
          CREATE TABLE boreholes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            projectId INTEGER,
            boreholeNo TEXT,
            latitude REAL,
            longitude REAL,
            elevation REAL,
            weather TEXT,
            started TEXT,
            finished TEXT,
            finalDepth REAL,
            remarks TEXT
          )
        ''');
      },
    );
  }

  // INSERT PROJECT
  Future<int> insertProject(Project project) async {
    final db = await database;
    return await db.insert('projects', project.toMap());
  }

  // GET ALL PROJECTS
  Future<List<Project>> getProjects() async {
    final db = await database;
    final result = await db.query('projects');

    return result.map((e) => Project.fromMap(e)).toList();
  }

  // DELETE PROJECT
  Future<int> deleteProject(int id) async {
    final db = await database;
    return await db.delete('projects', where: 'id = ?', whereArgs: [id]);
  }
}
