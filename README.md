# RFID Scanner Pro

A professional RFID scanner app for Zebra RFID scanners, built with Flutter and the Zebra RFID SDK.

## Features

### RFID Reader Connection
- Bluetooth connection to Zebra RFID scanners
- Auto-detect nearby Zebra scanners
- Connect/disconnect functionality
- Connection status indicator
- Reconnect handling

### RFID Tag Reading
- Single tag reading
- Continuous inventory scanning
- Real-time tag detection
- RSSI display
- EPC display
- Timestamp logging

### RFID Tag Writing
- Write EPC to RFID tag
- Lock tag functionality
- Verify write success
- Validation before writing

### Local Database Storage
- SQLite local database using Floor ORM
- Tables for scanned tags, write history, and device logs
- CRUD operations with repository pattern
- Search and filter functionality

## Tech Stack

- Flutter (latest stable version)
- Dart
- Zebra RFID SDK
- SQLite with Floor ORM
- Riverpod for state management
- Material Design 3
- Permission handler

## Architecture

The app follows a clean architecture pattern with the following layers:

```
lib/
 ├── core/
 │    ├── database/
 │    ├── services/
 │    ├── utils/
 │    ├── constants/
 │
 ├── features/
 │    ├── scanner/
 │    ├── writer/
 │    ├── history/
 │    ├── settings/
 │
 ├── models/
 ├── repositories/
 ├── providers/
 ├── widgets/
 ├── screens/
 └── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK installed (>=3.0.0)
- Android device or emulator with Bluetooth support
- Zebra RFID scanner (e.g., RFD8500)

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies: `flutter pub get`
4. Run the app: `flutter run`

### Permissions

The app requires the following permissions:

- Bluetooth permissions
- Bluetooth scan permissions
- Location permissions (for Bluetooth scan on Android)
- Storage permissions (for data export)

### Usage

1. **Connecting to a Scanner**: Tap "Connect" on the scanner screen to detect and connect to available Zebra scanners.
2. **Reading Tags**: Press "Start Scan" to begin continuous tag reading. Tags will appear in real-time.
3. **Writing Tags**: Navigate to the writer screen, enter a valid EPC, and press "Write Tag".
4. **Viewing History**: Access the history screen to view past scans and write operations.
5. **Settings**: Customize scanner configuration, notifications, and appearance.

## Database Structure

### Scanned Tags Table

```
id (integer, primary key)
epc (text)
tid (text)
rssi (integer)
scanned_at (datetime)
device_name (text)
synced_status (boolean)
```

### Write History Table

```
id (integer, primary key)
epc (text)
tid (text)
success (boolean)
error_message (text)
written_at (datetime)
device_name (text)
```

### Device Logs Table

```
id (integer, primary key)
device_name (text)
status (text)
error_message (text)
logged_at (datetime)
```

## State Management

The app uses Riverpod for state management with the following providers:

- `databaseProvider`: Provides database instance
- `zebraRfidServiceProvider`: Zebra RFID service wrapper
- `connectionStateProvider`: Connection status
- `scanningStateProvider`: Scanning status
- `scannedTagsProvider`: List of scanned tags
- `availableDevicesProvider`: Available Zebra scanners
- `writeHistoryProvider`: Write history
- `deviceLogsProvider`: Device logs

## Error Handling

The app includes comprehensive error handling for:

- Reader connection errors
- Write failures
- Validation errors
- Database exceptions
- Bluetooth permission handling

## Performance Optimization

- Optimized for continuous scanning performance
- Efficient UI rendering with minimal rebuilds
- Proper memory management
- Pagination and lazy loading for large datasets

## Future Enhancements

- Cloud synchronization
- API integration
- Authentication
- Advanced filtering and reporting
- Batch tag operations
- Multi-language support

## License

MIT License

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
