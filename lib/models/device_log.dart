import 'package:floor/floor.dart';

@Entity(tableName: 'device_logs')
class DeviceLog {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String deviceName;
  final String status;
  final String? errorMessage;
  final DateTime loggedAt;

  DeviceLog({
    this.id,
    required this.deviceName,
    required this.status,
    this.errorMessage,
    required this.loggedAt,
  });

  DeviceLog copyWith({
    int? id,
    String? deviceName,
    String? status,
    String? errorMessage,
    DateTime? loggedAt,
  }) {
    return DeviceLog(
      id: id ?? this.id,
      deviceName: deviceName ?? this.deviceName,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }

  @override
  String toString() {
    return 'DeviceLog{id: $id, deviceName: $deviceName, status: $status, errorMessage: $errorMessage, loggedAt: $loggedAt}';
  }
}
