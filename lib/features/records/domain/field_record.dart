import 'package:equatable/equatable.dart';
import 'package:fieldlog/features/records/domain/sync_status.dart';

class FieldRecord extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final double? latitude;
  final double? longitude;
  final String? photoPath;
  final SyncStatus syncStatus;
  final DateTime updatedAt;

  const FieldRecord({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.latitude,
    this.longitude,
    this.photoPath,
    this.syncStatus = SyncStatus.pending,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    date,
    latitude,
    longitude,
    photoPath,
    syncStatus,
    updatedAt,
  ];

  FieldRecord copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    double? latitude,
    double? longitude,
    String? photoPath,
    SyncStatus? syncStatus,
    DateTime? updatedAt,
  }) {
    return FieldRecord(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      photoPath: photoPath ?? this.photoPath,
      syncStatus: syncStatus ?? this.syncStatus,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
