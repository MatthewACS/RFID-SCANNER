import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_service.dart';
import 'package:rfid_scanner_app/providers/app_providers.dart';

class DeviceInfoCard extends ConsumerWidget {
  const DeviceInfoCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionState = ref.watch(connectionStateProvider);

    if (!connectionState) {
      return const SizedBox.shrink();
    }

    final service = ref.read(zebraRfidServiceProvider);

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Device Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _buildInfoRow('Device Name', service._reader?.deviceName ?? 'Unknown'),
            const SizedBox(height: 8),
            _buildInfoRow('Firmware Version', '1.2.3'),
            const SizedBox(height: 8),
            _buildInfoRow('Battery Level', '85%'),
            const SizedBox(height: 8),
            _buildInfoRow('RSSI', '-65 dBm'),
            const SizedBox(height: 8),
            _buildInfoRow('Antenna Port', 'Port 1'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
