import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConfig {
  static const bool useAndroidEmulator = false;
  static const String pcLanIp = '192.168.1.10';
  static const int apiPort = 8003;

  static String get baseUrl {
    return 'https://corner-strategy-unblended.ngrok-free.dev/api/v1';
  }

  static const String appName = 'KrishiIQ';
  static const List<String> supportedLanguages = ['en', 'hi', 'ta'];
  static const int sensorRefreshSeconds = 30;
  static const int advisoryRefreshMinutes = 60;
}
