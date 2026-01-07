import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../../data/models/mushroom_log.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('mushrooms.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE logs (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      imagePath TEXT NOT NULL,
      mushroomName TEXT NOT NULL,
      riskLabel TEXT NOT NULL,
      confidence REAL NOT NULL,
      dateTime TEXT NOT NULL,
      latitude REAL,
      longitude REAL
    )
    ''');
  }

  Future<int> create(MushroomLog log) async {
    final db = await instance.database;
    return await db.insert('logs', log.toMap());
  }

  Future<List<MushroomLog>> readAllLogs() async {
    final db = await instance.database;
    final orderBy = 'dateTime DESC'; // En yeniden en eskiye
    final result = await db.query('logs', orderBy: orderBy);
    return result.map((json) => MushroomLog.fromMap(json)).toList();
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'logs',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}