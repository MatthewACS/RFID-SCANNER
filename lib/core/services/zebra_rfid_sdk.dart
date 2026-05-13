import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

final logger = Logger();

class TagData {
  final String epc;
  final String tid;
  final int rssi;

  TagData({
    required this.epc,
    required this.tid,
    required this.rssi,
  });

  @override
  String toString() {
    return 'TagData{epc: $epc, tid: $tid, rssi: $rssi}';
  }
}

class RFIDReader {
  final String deviceName;
  bool _isConnected = false;
  bool _isScanning = false;

  Function()? onConnectionLost;
  Function()? onBatteryLow;

  RFIDReader(this.deviceName);

  // Connect to RFID reader
  Future<bool> connect() async {
    try {
      logger.d('Connecting to $deviceName');
      await Future.delayed(const Duration(seconds: 2));
      _isConnected = true;
      logger.d('Connected to $deviceName');
      return true;
    } catch (e) {
      logger.e('Connection error: $e');
      return false;
    }
  }

  // Disconnect from RFID reader
  Future<void> disconnect() async {
    try {
      logger.d('Disconnecting from $deviceName');
      await Future.delayed(const Duration(seconds: 1));
      _isConnected = false;
      logger.d('Disconnected from $deviceName');
    } catch (e) {
      logger.e('Disconnect error: $e');
    }
  }

  // Start continuous inventory scanning
  Future<void> startInventory({
    required Function(TagData) onTagRead,
    required Function() onInventoryComplete,
  }) async {
    if (!_isConnected) {
      logger.e('Cannot start inventory: not connected');
      return;
    }

    _isScanning = true;
    logger.d('Starting inventory scan');

    // Simulate tag reading
    final mockTags = [
      TagData(
        epc: '1A2B3C4D5E6F7890',
        tid: '1234567890ABCDEF',
        rssi: -65,
      ),
      TagData(
        epc: '90786F5E4D3C2B1A',
        tid: 'FEDCBA0987654321',
        rssi: -72,
      ),
      TagData(
        epc: 'ABCDEF1234567890',
        tid: '0123456789ABCDEF',
        rssi: -58,
      ),
    ];

    for (int i = 0; i < mockTags.length && _isScanning; i++) {
      await Future.delayed(const Duration(seconds: 1));
      onTagRead(mockTags[i]);
    }

    if (_isScanning) {
      _isScanning = false;
      onInventoryComplete();
    }
  }

  // Stop scanning
  Future<void> stopInventory() async {
    logger.d('Stopping inventory scan');
    _isScanning = false;
  }

  // Write EPC to tag
  Future<bool> writeTag(String epc) async {
    if (!_isConnected) {
      logger.e('Cannot write tag: not connected');
      return false;
    }

    try {
      logger.d('Writing EPC $epc');
      await Future.delayed(const Duration(seconds: 3));
      logger.d('EPC $epc written successfully');
      return true;
    } catch (e) {
      logger.e('Write error: $e');
      return false;
    }
  }

  // Lock tag
  Future<bool> lockTag() async {
    if (!_isConnected) {
      logger.e('Cannot lock tag: not connected');
      return false;
    }

    try {
      logger.d('Locking tag');
      await Future.delayed(const Duration(seconds: 2));
      logger.d('Tag locked successfully');
      return true;
    } catch (e) {
      logger.e('Lock tag error: $e');
      return false;
    }
  }

  // Get available RFID devices
  static Future<List<String>> getAvailableDevices() async {
    try {
      logger.d('Searching for available RFID devices');
      await Future.delayed(const Duration(seconds: 1));
      return [
        'Zebra RFD8500',
        'Zebra RFD40',
        'Zebra DS9900',
      ];
    } catch (e) {
      logger.e('Get available devices error: $e');
      return [];
    }
  }
}
