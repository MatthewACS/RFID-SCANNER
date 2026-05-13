class Validators {
  static bool isValidHex(String value) {
    final hexRegExp = RegExp(r'^[0-9A-Fa-f]+$');
    return hexRegExp.hasMatch(value);
  }

  static bool isValidEpc(String value) {
    return isValidHex(value) && value.length >= 8 && value.length <= 32;
  }

  static bool isValidTid(String value) {
    return isValidHex(value) && value.length >= 8;
  }

  static bool isValidRfidData(String value) {
    return isValidHex(value);
  }

  static bool isNumeric(String value) {
    if (value == null || value.isEmpty) {
      return false;
    }
    return double.tryParse(value) != null;
  }

  static bool isValidPort(String value) {
    final port = int.tryParse(value);
    return port != null && port >= 1 && port <= 4;
  }

  static String? validateEpc(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an EPC';
    }
    if (!isValidEpc(value)) {
      return 'EPC must be a valid hexadecimal string (8-32 characters)';
    }
    return null;
  }

  static String? validateTid(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a TID';
    }
    if (!isValidTid(value)) {
      return 'TID must be a valid hexadecimal string (8+ characters)';
    }
    return null;
  }

  static String? validateNumeric(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter a $fieldName';
    }
    if (!isNumeric(value)) {
      return '$fieldName must be a numeric value';
    }
    return null;
  }

  static String? validatePort(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a port number';
    }
    if (!isValidPort(value)) {
      return 'Port must be between 1 and 4';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  static String? validateRange(String? value, String fieldName, int min, int max) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    final numValue = int.tryParse(value);
    if (numValue == null) {
      return '$fieldName must be a numeric value';
    }
    if (numValue < min || numValue > max) {
      return '$fieldName must be between $min and $max';
    }
    return null;
  }
}
