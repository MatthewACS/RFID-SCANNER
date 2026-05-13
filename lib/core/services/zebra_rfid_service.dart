import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import './zebra_rfid_sdk.dart';
import '../../models/scanned_tag.dart';
import '../../models/write_history.dart';
import '../../models/device_log.dart';

final logger = Logger();

class ZebraRfidService {
  static final ZebraRfidService _instance = ZebraRfidService._internal();

  factory ZebraRfidService() => _instance;

  ZebraRfidService._internal();

  RFIDReader? _reader;
  bool _isConnected = false;
  bool _isScanning = false;
  List<ScannedTag> _scannedTags = [];
  final List<Function(ScannedTag)> _tagListeners = [];
  final List<Function(bool)> _connectionListeners = [];
  final List<Function(bool)> _scanningListeners = [];

  bool get isConnected => _isConnected;
  bool get isScanning => _isScanning;
  List<ScannedTag> get scannedTags => _scannedTags;

  // Connect to RFID reader
  Future<bool> connect(String deviceName) async {
    try {
      _reader = RFIDReader(deviceName);
      final connected = await _reader?.connect();

      if (connected == true) {
        _isConnected = true;
        _addDeviceLog(deviceName, 'Connected');
        _notifyConnectionListeners(true);
        _setupReaderListeners();
        logger.d('Successfully connected to $deviceName');
        return true;
      } else {
        _addDeviceLog(deviceName, 'Connection failed');
        logger.e('Failed to connect to $deviceName');
        return false;
      }
    } catch (e) {
      _addDeviceLog(deviceName, 'Connection error');
      logger.e('Connection error: $e');
      return false;
    }
  }

  // Disconnect from RFID reader
  Future<void> disconnect() async {
    try {
      if (_reader != null) {
        await stopScanning();
        await _reader?.disconnect();
        _reader = null;
        _isConnected = false;
        _notifyConnectionListeners(false);
        logger.d('Disconnected from RFID reader');
      }
    } catch (e) {
      logger.e('Disconnect error: $e');
    }
  }

  // Start continuous inventory scanning
  Future<void> startScanning() async {
    if (!_isConnected || _isScanning) return;

    try {
      _isScanning = true;
      _scannedTags.clear();
      _notifyScanningListeners(true);

      await _reader?.startInventory(
        onTagRead: (tagData) {
          final tag = ScannedTag(
            epc: tagData.epc,
            tid: tagData.tid,
            rssi: tagData.rssi,
            scannedAt: DateTime.now(),
            deviceName: _reader?.deviceName ?? 'Unknown Device',
          );

          // Filter duplicates
          if (!_scannedTags.any((t) => t.epc == tag.epc)) {
            _scannedTags.add(tag);
            _notifyTagListeners(tag);
          }
        },
        onInventoryComplete: () {
          logger.d('Inventory scan completed');
        },
      );
    } catch (e) {
      logger.e('Scanning error: $e');
      _isScanning = false;
      _notifyScanningListeners(false);
    }
  }

  // Stop scanning
  Future<void> stopScanning() async {
    if (!_isScanning) return;

    try {
      await _reader?.stopInventory();
      _isScanning = false;
      _notifyScanningListeners(false);
      logger.d('Scanning stopped');
    } catch (e) {
      logger.e('Stop scanning error: $e');
    }
  }

  // Write EPC to tag
  Future<WriteHistory> writeEpc(String epc) async {
    try {
      final success = await _reader?.writeTag(epc);

      return WriteHistory(
        epc: epc,
        tid: 'Unknown',
        success: success == true,
        errorMessage: success == false ? 'Write failed' : null,
        writtenAt: DateTime.now(),
        deviceName: _reader?.deviceName ?? 'Unknown Device',
      );
    } catch (e) {
      logger.e('Write error: $e');
      return WriteHistory(
        epc: epc,
        tid: 'Unknown',
        success: false,
        errorMessage: e.toString(),
        writtenAt: DateTime.now(),
        deviceName: _reader?.deviceName ?? 'Unknown Device',
      );
    }
  }

  // Lock tag
  Future<bool> lockTag(String epc) async {
    try {
      return await _reader?.lockTag() ?? false;
    } catch (e) {
      logger.e('Lock tag error: $e');
      return false;
    }
  }

  // Get available RFID devices
  Future<List<String>> getAvailableDevices() async {
    try {
      return await RFIDReader.getAvailableDevices();
    } catch (e) {
      logger.e('Get devices error: $e');
      return [];
    }
  }

  // Setup reader event listeners
  void _setupReaderListeners() {
    _reader?.onConnectionLost = () {
      _isConnected = false;
      _isScanning = false;
      _notifyConnectionListeners(false);
      _notifyScanningListeners(false);
      _addDeviceLog(_reader?.deviceName ?? 'Unknown Device', 'Connection lost');
      logger.e('Reader connection lost');
    };

    _reader?.onBatteryLow = () {
      logger.warning('Reader battery low');
    };
  }

  // Device log helper
  void _addDeviceLog(String deviceName, String status, {String? error}) {
    final log = DeviceLog(
      deviceName: deviceName,
      status: status,
      errorMessage: error,
      loggedAt: DateTime.now(),
    );
    // TODO: Save device log to database
  }

  // Listener registration
  void addTagListener(Function(ScannedTag) listener) {
    _tagListeners.add(listener);
  }

  void removeTagListener(Function(ScannedTag) listener) {
    _tagListeners.remove(listener);
  }

  void addConnectionListener(Function(bool) listener) {
    _connectionListeners.add(listener);
  }

  void removeConnectionListener(Function(bool) listener) {
    _connectionListeners.remove(listener);
  }

  void addScanningListener(Function(bool) listener) {
    _scanningListeners.add(listener);
  }

  void removeScanningListener(Function(bool) listener) {
    _scanningListeners.remove(listener);
  }

  // Notify listeners
  void _notifyTagListeners(ScannedTag tag) {
    for (final listener in _tagListeners) {
      listener(tag);
    }
  }

  void _notifyConnectionListeners(bool connected) {
    for (final listener in _connectionListeners) {
      listener(connected);
    }
  }

  void _notifyScanningListeners(bool scanning) {
    for (final listener in _scanningListeners) {
      listener(scanning);
    }
  }

  // Dispose method
  void dispose() {
    disconnect();
    _tagListeners.clear();
    _connectionListeners.clear();
    _scanningListeners.clear();
  }
}
