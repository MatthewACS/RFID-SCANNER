import 'package:floor/floor.dart';
import 'package:uuid/uuid.dart';

@Entity(tableName: 'scanned_tags')
class ScannedTag {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String epc;
  final String tid;
  final int rssi;
  final DateTime scannedAt;
  final String deviceName;
  final bool syncedStatus;

  ScannedTag({
    this.id,
    required this.epc,
    required this.tid,
    required this.rssi,
    required this.scannedAt,
    required this.deviceName,
    this.syncedStatus = false,
  });

  ScannedTag copyWith({
    int? id,
    String? epc,
    String? tid,
    int? rssi,
    DateTime? scannedAt,
    String? deviceName,
    bool? syncedStatus,
  }) {
    return ScannedTag(
      id: id ?? this.id,
      epc: epc ?? this.epc,
      tid: tid ?? this.tid,
      rssi: rssi ?? this.rssi,
      scannedAt: scannedAt ?? this.scannedAt,
      deviceName: deviceName ?? this.deviceName,
      syncedStatus: syncedStatus ?? this.syncedStatus,
    );
  }

  @override
  String toString() {
    return 'ScannedTag{id: $id, epc: $epc, tid: $tid, rssi: $rssi, scannedAt: $scannedAt, deviceName: $deviceName, syncedStatus: $syncedStatus}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScannedTag &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          epc == other.epc;

  @override
  int get hashCode => id.hashCode ^ epc.hashCode;
}
