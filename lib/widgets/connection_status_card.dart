import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/providers/app_providers.dart';
import 'package:rfid_scanner_app/core/constants/colors.dart';

class ConnectionStatusCard extends ConsumerWidget {
  const ConnectionStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionState = ref.watch(connectionStateProvider);
    final availableDevices = ref.watch(availableDevicesProvider);

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Connection Status',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: connectionState ? Colors.green : Colors.red,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            connectionState ? 'Connected' : 'Disconnected',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: connectionState ? Colors.green : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                if (!connectionState)
                  ElevatedButton(
                    onPressed: () => _connectToScanner(context, ref),
                    child: const Text('Connect'),
                  ),
                if (connectionState)
                  OutlinedButton(
                    onPressed: () => _disconnectScanner(context, ref),
                    child: const Text('Disconnect'),
                  ),
              ],
            ),
            if (availableDevices.value?.isEmpty ?? true)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'No RFID scanners available. Please ensure your scanner is powered on and in discovery mode.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _connectToScanner(BuildContext context, WidgetRef ref) {
    final availableDevices = ref.read(availableDevicesProvider);

    if (availableDevices.value == null || availableDevices.value!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No RFID scanners available'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (availableDevices.value!.length == 1) {
      _connectToDevice(context, ref, availableDevices.value!.first);
    } else {
      _showDeviceSelectionDialog(context, ref, availableDevices.value!);
    }
  }

  void _showDeviceSelectionDialog(
      BuildContext context, WidgetRef ref, List<String> devices) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select RFID Scanner'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: devices.length,
            itemBuilder: (context, index) {
              final device = devices[index];
              return ListTile(
                title: Text(device),
                onTap: () {
                  Navigator.pop(context);
                  _connectToDevice(context, ref, device);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _connectToDevice(BuildContext context, WidgetRef ref, String deviceName) {
    ref
        .read(deviceConnectionProvider(deviceName).future)
        .then((connected) {
      if (connected) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Connected to $deviceName'),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to connect to scanner'),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  void _disconnectScanner(BuildContext context, WidgetRef ref) {
    final service = ref.read(zebraRfidServiceProvider);
    service.disconnect();
    ref.read(connectionStateProvider.notifier).state = false;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Disconnected from scanner'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
