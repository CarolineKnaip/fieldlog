import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  AppDatabase._();
  static final instance = AppDatabase._();
  static const recordsTable = 'records';

  Database? _database;

  Future<String> _getPath() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'fieldlog.db');
    return path;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $recordsTable (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        date TEXT NOT NULL,
        latitude REAL,
        longitude REAL,
        photo_path TEXT,
        sync_status TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
      ''');
  }

  Future<void> _open() async {
    final path = await _getPath();
    _database = await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    await _open();
    return _database!;
  }
}
