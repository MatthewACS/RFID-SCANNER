import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/models/scanned_tag.dart';

class TagListTile extends ConsumerWidget {
  final ScannedTag tag;

  const TagListTile({
    super.key,
    required this.tag,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // EPC and TID
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTagInfo('EPC', tag.epc),
                      const SizedBox(height: 4),
                      _buildTagInfo('TID', tag.tid),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // RSSI indicator
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildRssiIndicator(tag.rssi),
                    const SizedBox(height: 4),
                    Text(
                      '${tag.rssi} dBm',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Scan time and device
            Row(
              children: [
                Expanded(
                  child: Text(
                    _formatDateTime(tag.scannedAt),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ),
                Text(
                  tag.deviceName,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTagInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildRssiIndicator(int rssi) {
    double signalStrength = _getSignalStrength(rssi);
    Color signalColor = _getSignalColor(signalStrength);

    return Container(
      width: 40,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Container(
            width: 40 * signalStrength,
            height: 20,
            decoration: BoxDecoration(
              color: signalColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Center(
            child: Icon(
              _getSignalIcon(signalStrength),
              color: Colors.white,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }

  double _getSignalStrength(int rssi) {
    if (rssi >= -50) return 1.0; // Excellent
    if (rssi >= -60) return 0.75; // Good
    if (rssi >= -70) return 0.5; // Fair
    if (rssi >= -80) return 0.25; // Poor
    return 0.1; // Very poor
  }

  Color _getSignalColor(double strength) {
    if (strength >= 0.75) return Colors.green;
    if (strength >= 0.5) return Colors.yellow;
    if (strength >= 0.25) return Colors.orange;
    return Colors.red;
  }

  IconData _getSignalIcon(double strength) {
    if (strength >= 0.75) return Icons.signal_cellular_4_bar;
    if (strength >= 0.5) return Icons.signal_cellular_3_bar;
    if (strength >= 0.25) return Icons.signal_cellular_2_bar;
    return Icons.signal_cellular_1_bar;
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.month}/${dateTime.day}/${dateTime.year} '
        '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}:'
        '${dateTime.second.toString().padLeft(2, '0')}';
  }
}
