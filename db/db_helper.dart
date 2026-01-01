// lib/db/db_helper.dart
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');
  }

  // cek user by username
  Future<User?> getUserByUsername(String username) async {
    final db = await instance.database;
    final res = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
      limit: 1,
    );
    if (res.isNotEmpty) return User.fromMap(res.first);
    return null;
  }

  // INSERT USER (kembali id atau -1 jika username sudah ada)
  Future<int> insertUser(User user) async {
    final db = await instance.database;

    // cek dulu apakah username ada
    final exists = await getUserByUsername(user.username);
    if (exists != null) {
      return -1; // username sudah ada
    }

    try {
      final id = await db.insert('users', user.toMap());
      return id;
    } catch (e) {
      // jika ada error lain, laporkan -1
      return -1;
    }
  }

  // LOGIN USER
  Future<User?> loginUser(String username, String password) async {
    final db = await instance.database;

    final res = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
      limit: 1,
    );

    if (res.isNotEmpty) return User.fromMap(res.first);
    return null;
  }
}
