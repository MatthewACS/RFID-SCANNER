import 'package:flutter_test/flutter_test.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_service.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_sdk.dart';
import 'package:rfid_scanner_app/models/scanned_tag.dart';
import 'package:rfid_scanner_app/models/write_history.dart';
import 'package:rfid_scanner_app/models/device_log.dart';

void main() {
  group('Zebra RFID Service Tests', () {
    late ZebraRfidService service;

    setUp(() {
      service = ZebraRfidService();
    });

    test('service should be initialized', () {
      expect(service, isNotNull);
      expect(service.isConnected, false);
      expect(service.isScanning, false);
      expect(service.scannedTags, isEmpty);
    });

    test('should connect to device', () async {
      final connected = await service.connect('Zebra RFD8500');
      expect(connected, true);
      expect(service.isConnected, true);
    });

    test('should start and stop scanning', () async {
      await service.connect('Zebra RFD8500');
      expect(service.isConnected, true);

      await service.startScanning();
      expect(service.isScanning, true);

      await Future.delayed(const Duration(seconds: 4));
      expect(service.scannedTags.length, greaterThan(0));

      await service.stopScanning();
      expect(service.isScanning, false);
    });

    test('should write EPC to tag', () async {
      await service.connect('Zebra RFD8500');
      expect(service.isConnected, true);

      final history = await service.writeEpc('1A2B3C4D5E6F7890');
      expect(history, isNotNull);
      expect(history.success, true);
      expect(history.epc, '1A2B3C4D5E6F7890');
    });

    test('should get available devices', () async {
      final devices = await service.getAvailableDevices();
      expect(devices, isNotNull);
      expect(devices.length, greaterThan(0));
    });

    test('should disconnect from device', () async {
      await service.connect('Zebra RFD8500');
      expect(service.isConnected, true);

      await service.disconnect();
      expect(service.isConnected, false);
    });
  });

  group('Data Models Tests', () {
    test('ScannedTag should be created correctly', () {
      final now = DateTime.now();
      final tag = ScannedTag(
        epc: '1A2B3C4D5E6F7890',
        tid: '1234567890ABCDEF',
        rssi: -65,
        scannedAt: now,
        deviceName: 'Zebra RFD8500',
        syncedStatus: false,
      );

      expect(tag.epc, '1A2B3C4D5E6F7890');
      expect(tag.tid, '1234567890ABCDEF');
      expect(tag.rssi, -65);
      expect(tag.scannedAt, now);
      expect(tag.deviceName, 'Zebra RFD8500');
      expect(tag.syncedStatus, false);
    });

    test('WriteHistory should be created correctly', () {
      final now = DateTime.now();
      final history = WriteHistory(
        epc: '1A2B3C4D5E6F7890',
        tid: '1234567890ABCDEF',
        success: true,
        errorMessage: null,
        writtenAt: now,
        deviceName: 'Zebra RFD8500',
      );

      expect(history.epc, '1A2B3C4D5E6F7890');
      expect(history.tid, '1234567890ABCDEF');
      expect(history.success, true);
      expect(history.errorMessage, isNull);
      expect(history.writtenAt, now);
      expect(history.deviceName, 'Zebra RFD8500');
    });

    test('DeviceLog should be created correctly', () {
      final now = DateTime.now();
      final log = DeviceLog(
        deviceName: 'Zebra RFD8500',
        status: 'Connected',
        errorMessage: null,
        loggedAt: now,
      );

      expect(log.deviceName, 'Zebra RFD8500');
      expect(log.status, 'Connected');
      expect(log.errorMessage, isNull);
      expect(log.loggedAt, now);
    });
  });

  group('Validators Tests', () {
    test('should validate hex strings', () {
      expect(Validators.isValidHex('1A2B3C4D5E6F7890'), true);
      expect(Validators.isValidHex('abcdef1234567890'), true);
      expect(Validators.isValidHex('GHIJKL'), false);
      expect(Validators.isValidHex(''), false);
    });

    test('should validate EPC', () {
      expect(Validators.isValidEpc('1A2B3C4D5E6F7890'), true);
      expect(Validators.isValidEpc('abcdef1234567890'), true);
      expect(Validators.isValidEpc('12345'), false);
      expect(Validators.isValidEpc('GHIJKL'), false);
    });
  });
}
