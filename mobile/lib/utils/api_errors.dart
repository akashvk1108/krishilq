import 'package:dio/dio.dart';

import '../config/app_config.dart';

String friendlyApiError(Object error) {
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return 'Cannot reach the server at ${AppConfig.baseUrl}.\n\n'
            '• Start backend: python -m uvicorn app.main:app --reload --host 0.0.0.0 --port ${AppConfig.apiPort}\n'
            '• Physical phone: set pcLanIp in lib/config/app_config.dart (current: ${AppConfig.pcLanIp})\n'
            '• Phone and PC must be on the same Wi‑Fi\n'
            '• Android emulator: set useAndroidEmulator = true';
      default:
        final status = error.response?.statusCode;
        final detail = error.response?.data;
        if (status != null) return 'Server error ($status): $detail';
    }
  }
  return error.toString();
}
