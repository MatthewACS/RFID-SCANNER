class AppStrings {
  // App title
  static const String appTitle = 'RFID Scanner Pro';

  // Screen titles
  static const String scannerScreenTitle = 'RFID Scanner';
  static const String writerScreenTitle = 'Write Tags';
  static const String historyScreenTitle = 'Scan History';
  static const String settingsScreenTitle = 'Settings';

  // Common messages
  static const String loading = 'Loading...';
  static const String noData = 'No data available';
  static const String error = 'An error occurred';
  static const String success = 'Success';
  static const String failed = 'Failed';
  static const String pleaseWait = 'Please wait...';
  static const String connect = 'Connect';
  static const String disconnect = 'Disconnect';
  static const String startScan = 'Start Scan';
  static const String stopScan = 'Stop Scan';
  static const String clear = 'Clear';
  static const String write = 'Write';
  static const String search = 'Search';
  static const String export = 'Export';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String yes = 'Yes';
  static const String no = 'No';
  static const String ok = 'OK';

  // Connection messages
  static const String connecting = 'Connecting...';
  static const String connected = 'Connected';
  static const String disconnected = 'Disconnected';
  static const String connectionError = 'Connection error';
  static const String deviceNotFound = 'Device not found';
  static const String scannerNotFound = 'Scanner not found';
  static const String selectScanner = 'Select Scanner';
  static const String availableDevices = 'Available Devices';
  static const String noDevicesAvailable = 'No devices available';
  static const String deviceConnected = 'Device connected successfully';
  static const String deviceDisconnected = 'Device disconnected';
  static const String connectionFailed = 'Connection failed';
  static const String deviceAlreadyConnected = 'Device already connected';
  static const String pleaseConnectDevice = 'Please connect a device first';

  // Scanning messages
  static const String scanning = 'Scanning...';
  static const String scanComplete = 'Scan complete';
  static const String scanFailed = 'Scan failed';
  static const String noTagsFound = 'No tags found';
  static const String tagsFound = 'Tags found';
  static const String tagScanned = 'Tag scanned';
  static const String scanStopped = 'Scan stopped';
  static const String startScanning = 'Start scanning to detect tags';
  static const String bringTagClose = 'Bring tag close to scanner';
  static const String tagAdded = 'Tag added to inventory';
  static const String tagAlreadyExists = 'Tag already in inventory';

  // Writing messages
  static const String writingTag = 'Writing tag...';
  static const String writeComplete = 'Write complete';
  static const String writeFailed = 'Write failed';
  static const String tagWritten = 'Tag written successfully';
  static const String invalidEpc = 'Invalid EPC format';
  static const String epcTooShort = 'EPC must be at least 16 characters';
  static const String epcTooLong = 'EPC must be at most 16 characters';
  static const String hexCharactersOnly = 'Only hex characters allowed';
  static const String pleaseEnterEpc = 'Please enter an EPC';
  static const String writeTag = 'Write Tag';
  static const String lockTag = 'Lock Tag';
  static const String tagLocked = 'Tag locked successfully';
  static const String tagLockFailed = 'Failed to lock tag';
  static const String verifyWrite = 'Verify Write';

  // History messages
  static const String scanHistory = 'Scan History';
  static const String writeHistory = 'Write History';
  static const String deviceLogs = 'Device Logs';
  static const String clearHistory = 'Clear History';
  static const String clearHistoryConfirm = 'Are you sure you want to clear all scan history?';
  static const String historyCleared = 'History cleared successfully';
  static const String noHistory = 'No scan history';
  static const String exportHistory = 'Export History';
  static const String exportFailed = 'Export failed';
  static const String exportSuccess = 'History exported successfully';
  static const String delete = 'Delete';
  static const String deleteConfirm = 'Are you sure you want to delete this item?';
  static const String itemDeleted = 'Item deleted successfully';

  // Settings messages
  static const String soundEnabled = 'Sound enabled';
  static const String soundDisabled = 'Sound disabled';
  static const String vibrationEnabled = 'Vibration enabled';
  static const String vibrationDisabled = 'Vibration disabled';
  static const String darkModeEnabled = 'Dark mode enabled';
  static const String darkModeDisabled = 'Dark mode disabled';
  static const String powerLevel = 'Power Level';
  static const String sessionMode = 'Session Mode';
  static const String autoReconnect = 'Auto Reconnect';
  static const String selectDevice = 'Select Device';
  static const String helpSupport = 'Help & Support';
  static const String privacyPolicy = 'Privacy Policy';
  static const String appVersion = 'App Version';
  static const String sdkVersion = 'SDK Version';

  // Error messages
  static const String permissionDenied = 'Permission denied';
  static const String permissionRequired = 'Permission required';
  static const String bluetoothDisabled = 'Bluetooth disabled';
  static const String locationDisabled = 'Location disabled';
  static const String pleaseEnableBluetooth = 'Please enable Bluetooth';
  static const String pleaseEnableLocation = 'Please enable Location';
  static const String notConnected = 'Not connected to scanner';
  static const String invalidOperation = 'Invalid operation';
  static const String operationFailed = 'Operation failed';
  static const String writeProtected = 'Tag is write protected';
  static const String tagAlreadyWritten = 'Tag already contains this EPC';
  static const String tagNotSupported = 'Tag type not supported';

  // Success messages
  static const String operationSuccess = 'Operation completed successfully';
  static const String tagLockedSuccess = 'Tag locked successfully';
  static const String writeSuccess = 'Tag written successfully';
  static const String clearSuccess = 'All tags cleared';
  static const String tagsSaved = 'Tags saved to database';
}
