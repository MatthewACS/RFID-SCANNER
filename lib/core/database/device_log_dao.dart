import 'package:floor/floor.dart';
import '../models/device_log.dart';

@dao
abstract class DeviceLogDao {
  @Query('SELECT * FROM device_logs ORDER BY logged_at DESC')
  Future<List<DeviceLog>> findAllDeviceLogs();

  @Query('SELECT * FROM device_logs WHERE device_name LIKE :query OR status LIKE :query ORDER BY logged_at DESC')
  Future<List<DeviceLog>> searchDeviceLogs(String query);

  @insert
  Future<int> insertDeviceLog(DeviceLog deviceLog);

  @insert
  Future<List<int>> insertDeviceLogs(List<DeviceLog> deviceLogs);

  @delete
  Future<int> deleteDeviceLog(DeviceLog deviceLog);

  @Query('DELETE FROM device_logs')
  Future<void> deleteAllDeviceLogs();

  @Query('SELECT COUNT(*) FROM device_logs')
  Future<int> getDeviceLogCount();
}
