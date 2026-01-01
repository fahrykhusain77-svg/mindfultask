// lib/database/todo_db.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/todo_model.dart';

class TodoDB {
  static final TodoDB instance = TodoDB._init();
  static Database? _database;

  TodoDB._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('todos.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE todos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        date TEXT,
        created_at TEXT,
        isDone INTEGER NOT NULL
      )
    ''');
  }

  // ===========================================================
  //                          INSERT
  // ===========================================================
  Future<int> insertTodo(Todo todo) async {
    final db = await instance.database;
    return await db.insert('todos', todo.toMap());
  }

  // ===========================================================
  //        READ: GET TODOS BY USER (PENTING UNTUK LOGIN)
  // ===========================================================
  Future<List<Todo>> getTodosByUser(int userId) async {
    final db = await instance.database;

    final result = await db.query(
      'todos',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'id DESC',
    );

    return result.map((m) => Todo.fromMap(m)).toList();
  }

  // ===========================================================
  //                          UPDATE
  // ===========================================================
  Future<int> updateTodo(Todo todo) async {
    final db = await instance.database;

    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // ===========================================================
  //                          DELETE
  // ===========================================================
  Future<int> deleteTodo(int id) async {
    final db = await instance.database;

    return await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }
}
