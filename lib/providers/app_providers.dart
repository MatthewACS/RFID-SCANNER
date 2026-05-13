import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/core/database/app_database.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_service.dart';
import 'package:rfid_scanner_app/repositories/scanned_tag_repository.dart';
import 'package:rfid_scanner_app/repositories/write_history_repository.dart';
import 'package:rfid_scanner_app/repositories/device_log_repository.dart';
import 'package:rfid_scanner_app/core/database/scanned_tag_dao.dart';
import 'package:rfid_scanner_app/core/database/write_history_dao.dart';
import 'package:rfid_scanner_app/core/database/device_log_dao.dart';

// Database provider
final databaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('Database must be initialized');
});

// DAO providers
final scannedTagDaoProvider = Provider<ScannedTagDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.scannedTagDao;
});

final writeHistoryDaoProvider = Provider<WriteHistoryDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.writeHistoryDao;
});

final deviceLogDaoProvider = Provider<DeviceLogDao>((ref) {
  final database = ref.watch(databaseProvider);
  return database.deviceLogDao;
});

// Repository providers
final scannedTagRepositoryProvider = Provider<ScannedTagRepository>((ref) {
  final dao = ref.watch(scannedTagDaoProvider);
  return ScannedTagRepository(dao);
});

final writeHistoryRepositoryProvider = Provider<WriteHistoryRepository>((ref) {
  final dao = ref.watch(writeHistoryDaoProvider);
  return WriteHistoryRepository(dao);
});

final deviceLogRepositoryProvider = Provider<DeviceLogRepository>((ref) {
  final dao = ref.watch(deviceLogDaoProvider);
  return DeviceLogRepository(dao);
});

// RFID service provider
final zebraRfidServiceProvider = Provider<ZebraRfidService>((ref) {
  final service = ZebraRfidService();
  ref.onDispose(() => service.dispose());
  return service;
});

// Connection state provider
final connectionStateProvider = StateProvider<bool>((ref) => false);

// Scanning state provider
final scanningStateProvider = StateProvider<bool>((ref) => false);

// Scanned tags list provider
final scannedTagsProvider = StateNotifierProvider<ScannedTagsNotifier, List<ScannedTag>>(
  (ref) => ScannedTagsNotifier(ref),
);

class ScannedTagsNotifier extends StateNotifier<List<ScannedTag>> {
  final Ref ref;

  ScannedTagsNotifier(this.ref) : super([]) {
    _initializeTags();
    _setupTagListener();
  }

  Future<void> _initializeTags() async {
    final repository = ref.watch(scannedTagRepositoryProvider);
    final tags = await repository.getAllTags();
    state = tags;
  }

  void _setupTagListener() {
    final service = ref.watch(zebraRfidServiceProvider);
    service.addTagListener((tag) {
      state = [...state, tag];
    });
  }

  Future<void> refreshTags() async {
    await _initializeTags();
  }

  Future<void> clearTags() async {
    final repository = ref.watch(scannedTagRepositoryProvider);
    await repository.deleteAllTags();
    state = [];
  }
}

// Available devices provider
final availableDevicesProvider = FutureProvider<List<String>>((ref) async {
  final service = ref.watch(zebraRfidServiceProvider);
  return await service.getAvailableDevices();
});

// Device connection provider
final deviceConnectionProvider =
    FutureProvider.family<bool, String>((ref, deviceName) async {
  final service = ref.watch(zebraRfidServiceProvider);
  final connected = await service.connect(deviceName);
  ref.read(connectionStateProvider.notifier).state = connected;
  return connected;
});

// Write history provider
final writeHistoryProvider = FutureProvider<List<WriteHistory>>((ref) async {
  final repository = ref.watch(writeHistoryRepositoryProvider);
  return await repository.getAllWriteHistory();
});

// Device logs provider
final deviceLogsProvider = FutureProvider<List<DeviceLog>>((ref) async {
  final repository = ref.watch(deviceLogRepositoryProvider);
  return await repository.getAllDeviceLogs();
});
