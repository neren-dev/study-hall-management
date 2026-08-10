import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

/// Supported platforms
enum AppPlatform { web, android, ios }

/// Get current platform, web is prioritized
AppPlatform get currentPlatform {
  if (kIsWeb) return AppPlatform.web;
  if (Platform.isAndroid) return AppPlatform.android;
  if (Platform.isIOS) return AppPlatform.ios;
  return AppPlatform.web; // fallback
}
