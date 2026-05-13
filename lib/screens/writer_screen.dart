import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rfid_scanner_app/core/services/zebra_rfid_service.dart';
import 'package:rfid_scanner_app/providers/app_providers.dart';
import 'package:rfid_scanner_app/core/constants/colors.dart';
import 'package:rfid_scanner_app/core/constants/strings.dart';
import 'package:rfid_scanner_app/core/utils/validators.dart';
import 'package:rfid_scanner_app/widgets/connection_status_card.dart';
import 'package:rfid_scanner_app/widgets/device_info_card.dart';

class WriterScreen extends ConsumerStatefulWidget {
  const WriterScreen({super.key});

  @override
  ConsumerState<WriterScreen> createState() => _WriterScreenState();
}

class _WriterScreenState extends ConsumerState<WriterScreen> {
  final TextEditingController _epcController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isWriting = false;
  bool _writeSuccess = false;
  String? _writeError;

  @override
  void dispose() {
    _epcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final connectionState = ref.watch(connectionStateProvider);
    final writeHistory = ref.watch(writeHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.writerScreenTitle),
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

            // Write Form
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Write EPC to RFID Tag',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _epcController,
                        decoration: const InputDecoration(
                          labelText: 'EPC (Hexadecimal)',
                          hintText: 'Enter 16-character hexadecimal EPC',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter an EPC';
                          }
                          if (!Validators.isValidHex(value)) {
                            return 'EPC must be a valid hexadecimal string';
                          }
                          if (value.length != 16) {
                            return 'EPC must be exactly 16 characters long';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.text,
                        maxLength: 16,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: connectionState && !_isWriting
                            ? _writeTag
                            : null,
                        icon: const Icon(Icons.save),
                        label: const Text('Write Tag'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                      if (_isWriting)
                        const Padding(
                          padding: EdgeInsets.only(top: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(width: 16),
                              Text('Writing tag...'),
                            ],
                          ),
                        ),
                      if (_writeSuccess)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.green),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Tag written successfully!',
                                    style: TextStyle(color: Colors.green),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (_writeError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _writeError!,
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Write History
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: writeHistory.value,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Failed to load write history'),
                    );
                  }

                  final history = snapshot.data ?? [];

                  return history.isEmpty
                      ? _buildEmptyHistory()
                      : _buildHistoryList(history);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyHistory() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 80,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No write history',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryList(List<dynamic> history) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Recent Writes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: history.length,
                  itemBuilder: (context, index) {
                    final item = history[index];
                    return _buildHistoryItem(item);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryItem(dynamic item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            item.success ? Icons.check_circle : Icons.error,
            color: item.success ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.epc,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'TID: ${item.tid}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  item.writtenAt.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                if (!item.success)
                  Text(
                    item.errorMessage ?? 'Unknown error',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _writeTag() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isWriting = true;
      _writeSuccess = false;
      _writeError = null;
    });

    final service = ref.read(zebraRfidServiceProvider);
    final history = await service.writeEpc(_epcController.text);

    setState(() {
      _isWriting = false;
      _writeSuccess = history.success;
      _writeError = history.errorMessage;
    });

    // Refresh write history
    ref.refresh(writeHistoryProvider);
  }
}
