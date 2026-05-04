import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();

  static Database? _database;

  DBHelper._init();

  // 🔥 GET DATABASE
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tbcare.db');
    return _database!;
  }

  // 🔥 INIT DATABASE
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // 🔥 CREATE TABLES
  Future<void> _createDB(Database db, int version) async {
    // USER TABLE
    await db.execute('''
      CREATE TABLE user(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        age INTEGER,
        gender TEXT,
        start_date TEXT
      )
    ''');

    // MEDICINE TABLE
    await db.execute('''
      CREATE TABLE medicine(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        time TEXT
      )
    ''');

    // MONITORING TABLE
    await db.execute('''
      CREATE TABLE monitoring(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        taken INTEGER,
        symptoms TEXT,
        note TEXT
      )
    ''');
  }

  // =============================
  // 🔥 USER
  // =============================

  Future<int> insertUser(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('user', data);
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await instance.database;
    return await db.query('user');
  }

  Future<Map<String, dynamic>?> getUser() async {
    final db = await instance.database;
    final result = await db.query('user', limit: 1);
    return result.isNotEmpty ? result.first : null;
  }

  // =============================
  // 🔥 MEDICINE
  // =============================

  Future<int> insertMedicine(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('medicine', data);
  }

  Future<List<Map<String, dynamic>>> getMedicines() async {
    final db = await instance.database;
    return await db.query('medicine');
  }

  // =============================
  // 🔥 MONITORING
  // =============================

  Future<int> insertMonitoring(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('monitoring', data);
  }

  Future<List<Map<String, dynamic>>> getMonitoring() async {
    final db = await instance.database;
    return await db.query('monitoring', orderBy: 'date DESC');
  }
}
