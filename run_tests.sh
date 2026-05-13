#!/bin/bash

echo "Running RFID Scanner App Tests..."

# Check if Flutter is available
if ! command -v flutter &> /dev/null; then
    echo "Flutter is not installed. Please install Flutter from https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Get Flutter version
echo "Flutter version: $(flutter --version)"

# Run tests
echo "Running test suite..."
flutter test test/app_test.dart

# Check test results
if [ $? -eq 0 ]; then
    echo "All tests passed!"
else
    echo "Tests failed!"
    exit 1
fi
