import 'package:fieldlog/features/records/domain/field_record.dart';

abstract class RecordsRepository {
  Future<List<FieldRecord>> getAll();
  Future<FieldRecord?> getById(String id);
  Future<void> create(FieldRecord record);
  Future<void> update(FieldRecord record);
  Future<void> delete(String id);
}
