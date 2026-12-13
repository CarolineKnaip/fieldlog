import 'package:fieldlog/features/records/domain/field_record.dart';
import 'package:fieldlog/features/records/domain/sync_status.dart';

class FieldRecordModel extends FieldRecord {
  const FieldRecordModel({
    required super.id,
    required super.title,
    required super.description,
    required super.date,
    super.latitude,
    super.longitude,
    super.photoPath,
    required super.syncStatus,
    required super.updatedAt,
  });

  FieldRecordModel.fromEntity(FieldRecord record)
    : super(
        id: record.id,
        title: record.title,
        description: record.description,
        date: record.date,
        latitude: record.latitude,
        longitude: record.longitude,
        photoPath: record.photoPath,
        syncStatus: record.syncStatus,
        updatedAt: record.updatedAt,
      );

  FieldRecordModel.fromMap(Map<String, dynamic> map)
    : super(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        date: DateTime.parse(map['date'] as String),
        latitude: map['latitude']?.toDouble(),
        longitude: map['longitude']?.toDouble(),
        photoPath: map['photo_path'] as String?,
        syncStatus: SyncStatus.values.firstWhere(
          (status) => status.name == map['sync_status'],
          orElse: () => SyncStatus.pending,
        ),
        updatedAt: DateTime.parse(map['updated_at'] as String),
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toUtc().toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'photo_path': photoPath,
      'sync_status': syncStatus.name,
      'updated_at': updatedAt.toUtc().toIso8601String(),
    };
  }
}
