import 'dart:io';
import 'package:db_exos/models/todo_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class TodoAppDatabase {
  TodoAppDatabase._init();
  static final TodoAppDatabase instance = TodoAppDatabase._init();
  static Database? _database;
  final String todos = 'todos';
  final String _id = 'id';
  final String task = 'task';
  final String description = 'description';
  final String isDone = 'isDone';

  Future<Database> get database async {
    // if (_database != null) return _database!;
    _database = await initDB('appjus_db.db');
    return _database!;
  }

  Future<Database?> initDB(String filePath) async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, filePath);
    return openDatabase(path, version: 1, onCreate: CreateDB);
  }

  Future<void> CreateDB(Database db, int version) async {
    await db.execute(
      '''CREATE TABLE $todos($_id INTEGER PRIMARY KEY AUTOINCREMENT,$task TEXT NOT NULL,$description TEXT,$isDone INTEGER )''',
    );
  }

  Future<void> InsertNotes(
    String? id,
    String note,
    String descriptione,
    int fait,
  ) async {
    final db = await instance.database;
    await db.insert(todos, {
      _id: id,
      task: note,
      description: descriptione,
      isDone: fait,
    });
  }

  Future<List<MyTasks>> LireNotes() async {
    final db = await instance.database;
    final data = await db.query(todos);

    List<MyTasks> oneTask = data
        .map(
          (e) => MyTasks(
            id: (e[_id] as int?) ?? 0,
            Task: (e[task] as String?) ?? 'pas de Tache',
            Description: (e[description] as String?) ?? 'pas de description',
            Done: (e[isDone] as int?) ?? 1,
          ),
        )
        .toList();
    return oneTask;
  }

  Future<int> UpdateNotes(
    int? id,
    String note,
    String descriptione,
    int fait,
  ) async {
    final db = await instance.database;
    return await db.update(
      todos,
      {_id: id, task: note, description: descriptione, isDone: fait},
      where: '$_id=?',
      whereArgs: [id],
    );
  }

  Future<int> DeleteNotes(MyTasks mytasks) async {
    final db = await instance.database;
    return await db.delete(todos, where: '$_id = ?', whereArgs: [mytasks.id]);
  }

  Future<void> DeleteAll() async {
    final db = await instance.database;
    await db.delete('todos');
  }
}
