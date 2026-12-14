import 'package:fieldlog/features/records/data/datasources/records_local_datasource.dart';
import 'package:fieldlog/features/records/data/models/field_record_model.dart';
import 'package:fieldlog/features/records/domain/field_record.dart';
import 'package:fieldlog/features/records/domain/records_repository.dart';

class RecordsRepositoryImpl implements RecordsRepository {
  final RecordsLocalDataSource _localDataSource;
  RecordsRepositoryImpl(this._localDataSource);

  @override
  Future<List<FieldRecord>> getAll() async {
    return await _localDataSource.getAll();
  }

  @override
  Future<FieldRecord?> getById(String id) async {
    return await _localDataSource.getById(id);
  }

  @override
  Future<void> create(FieldRecord record) async {
    await _localDataSource.insert(FieldRecordModel.fromEntity(record));
  }

  @override
  Future<void> update(FieldRecord record) async {
    await _localDataSource.update(FieldRecordModel.fromEntity(record));
  }

  @override
  Future<void> delete(String id) async {
    await _localDataSource.delete(id);
  }
}
