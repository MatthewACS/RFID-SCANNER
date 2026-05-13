import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_service.dart';
import 'package:rfid_scanner_app/providers/app_providers.dart';
import 'package:rfid_scanner_app/core/constants/colors.dart';
import 'package:rfid_scanner_app/core/constants/strings.dart';
import 'package:rfid_scanner_app/widgets/tag_list_tile.dart';
import 'package:rfid_scanner_app/widgets/connection_status_card.dart';
import 'package:rfid_scanner_app/widgets/device_info_card.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  @override
  Widget build(BuildContext context) {
    final scanningState = ref.watch(scanningStateProvider);
    final connectionState = ref.watch(connectionStateProvider);
    final scannedTags = ref.watch(scannedTagsProvider);
    final availableDevices = ref.watch(availableDevicesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.scannerScreenTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.refresh(availableDevicesProvider);
            },
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Connection Status Card
            const ConnectionStatusCard(),
            const SizedBox(height: 16),

            // Device Information Card
            const DeviceInfoCard(),
            const SizedBox(height: 16),

            // Scan Controls
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Scan Counter: ${scannedTags.length}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        scanningState
                            ? const Text(
                                'Scanning...',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : const Text('Ready'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: connectionState
                                ? scanningState
                                    ? () => _stopScanning()
                                    : () => _startScanning()
                                : null,
                            icon: scanningState
                                ? const Icon(Icons.stop)
                                : const Icon(Icons.play_arrow),
                            label: Text(
                              scanningState ? 'Stop Scan' : 'Start Scan',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: scanningState
                                  ? Colors.red
                                  : Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        OutlinedButton.icon(
                          onPressed: scannedTags.isNotEmpty ? _clearTags : null,
                          icon: const Icon(Icons.clear),
                          label: const Text('Clear'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Scanned Tags List
            Expanded(
              child: scannedTags.isEmpty
                  ? _buildEmptyState(scanningState)
                  : _buildTagList(scannedTags),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isScanning) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isScanning ? Icons.searching : Icons.radio_button_off,
            size: 80,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            isScanning ? 'Searching for tags...' : 'No tags scanned yet',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            isScanning
                ? 'Bring RFID tags within range of the scanner'
                : 'Press Start Scan to begin',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTagList(List<dynamic> tags) {
    return ListView.builder(
      itemCount: tags.length,
      itemBuilder: (context, index) {
        final tag = tags[index];
        return TagListTile(tag: tag);
      },
    );
  }

  void _startScanning() {
    final service = ref.read(zebraRfidServiceProvider);
    service.startScanning();
    ref.read(scanningStateProvider.notifier).state = true;
  }

  void _stopScanning() {
    final service = ref.read(zebraRfidServiceProvider);
    service.stopScanning();
    ref.read(scanningStateProvider.notifier).state = false;
  }

  void _clearTags() {
    ref.read(scannedTagsProvider.notifier).clearTags();
  }
}
