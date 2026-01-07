import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class TodoAppDatabase {
  TodoAppDatabase._init();
  static final TodoAppDatabase instance = TodoAppDatabase._init();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB('app_db.db');
    return _database!;
  }

  Future<Database?> initDB(String filePath) async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, filePath);
    return openDatabase(path, version: 1, onCreate: CreateDB);
  }

  Future CreateDB(Database db, int version) async {
    await db.execute(
      '''CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT,notes TEXT NOT NULL,description TEXT NOT NULL,isDone INTEGER NOT NULL)''',
    );
  }

  Future<int> InsertNotes(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('todos', row);
  }

  Future<List<Map<String, dynamic>>> LireNotes() async {
    final db = await instance.database;
    return await db.query('todos');
  }

  Future<int> UpdateNotes(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.update('todos', row, where: 'id=?', whereArgs: [row['id']]);
  }

  Future<int> DeleteNotes(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.delete('todos', where: 'id=?', whereArgs: [row['id']]);
  }
}
