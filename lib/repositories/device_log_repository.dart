import '../core/database/app_database.dart';
import '../core/database/device_log_dao.dart';
import '../models/device_log.dart';

class DeviceLogRepository {
  final DeviceLogDao _deviceLogDao;

  DeviceLogRepository(this._deviceLogDao);

  Future<List<DeviceLog>> getAllDeviceLogs() {
    return _deviceLogDao.findAllDeviceLogs();
  }

  Future<List<DeviceLog>> searchDeviceLogs(String query) {
    return _deviceLogDao.searchDeviceLogs('%$query%');
  }

  Future<int> addDeviceLog(DeviceLog deviceLog) {
    return _deviceLogDao.insertDeviceLog(deviceLog);
  }

  Future<List<int>> addDeviceLogs(List<DeviceLog> deviceLogs) {
    return _deviceLogDao.insertDeviceLogs(deviceLogs);
  }

  Future<int> deleteDeviceLog(DeviceLog deviceLog) {
    return _deviceLogDao.deleteDeviceLog(deviceLog);
  }

  Future<void> deleteAllDeviceLogs() {
    return _deviceLogDao.deleteAllDeviceLogs();
  }

  Future<int> getDeviceLogCount() {
    return _deviceLogDao.getDeviceLogCount();
  }
}
