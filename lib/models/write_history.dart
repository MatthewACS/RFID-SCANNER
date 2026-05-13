import 'package:floor/floor.dart';

@Entity(tableName: 'write_history')
class WriteHistory {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String epc;
  final String tid;
  final bool success;
  final String? errorMessage;
  final DateTime writtenAt;
  final String deviceName;

  WriteHistory({
    this.id,
    required this.epc,
    required this.tid,
    required this.success,
    this.errorMessage,
    required this.writtenAt,
    required this.deviceName,
  });

  WriteHistory copyWith({
    int? id,
    String? epc,
    String? tid,
    bool? success,
    String? errorMessage,
    DateTime? writtenAt,
    String? deviceName,
  }) {
    return WriteHistory(
      id: id ?? this.id,
      epc: epc ?? this.epc,
      tid: tid ?? this.tid,
      success: success ?? this.success,
      errorMessage: errorMessage ?? this.errorMessage,
      writtenAt: writtenAt ?? this.writtenAt,
      deviceName: deviceName ?? this.deviceName,
    );
  }

  @override
  String toString() {
    return 'WriteHistory{id: $id, epc: $epc, tid: $tid, success: $success, errorMessage: $errorMessage, writtenAt: $writtenAt, deviceName: $deviceName}';
  }
}
