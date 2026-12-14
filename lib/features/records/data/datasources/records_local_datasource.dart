import 'package:sqflite/sqflite.dart';
import 'package:fieldlog/core/database/app_database.dart';
import 'package:fieldlog/features/records/data/models/field_record_model.dart';

class RecordsLocalDataSource {
  final AppDatabase _appDatabase;
  RecordsLocalDataSource(this._appDatabase);

  Future<void> insert(FieldRecordModel record) async {
    final db = await _appDatabase.database;
    await db.insert(
      AppDatabase.recordsTable,
      record.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> update(FieldRecordModel record) async {
    final db = await _appDatabase.database;
    await db.update(
      AppDatabase.recordsTable,
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<void> delete(String id) async {
    final db = await _appDatabase.database;
    await db.delete(AppDatabase.recordsTable, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<FieldRecordModel>> getAll() async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps = await db.query(
      AppDatabase.recordsTable,
      orderBy: 'date DESC',
    );
    return List.generate(maps.length, (i) {
      return FieldRecordModel.fromMap(maps[i]);
    });
  }

  Future<FieldRecordModel?> getById(String id) async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps = await db.query(
      AppDatabase.recordsTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isNotEmpty) {
      return FieldRecordModel.fromMap(maps.first);
    } else {
      return null;
    }
  }
}
