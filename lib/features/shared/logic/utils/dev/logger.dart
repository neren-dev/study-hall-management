import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

const logger = Logger(name: 'app');

class Logger {
  final String name;
  const Logger({required this.name});
  void log(String message) {
    if (kDebugMode) {
      developer.log(message, name: name);
    }
  }
}
