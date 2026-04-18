import 'package:flutter/foundation.dart';

class AppConfig {
  // ===== API CONFIGURATION =====
  
  /// Sử dụng mock data hay API thật
  /// true = Mock data (phát triển/testing)
  /// false = API thật (production)
  static const bool useMockData = false;
  
  /// URL base của backend API.
  ///
  /// Có thể override bằng `--dart-define=API_BASE_URL=...`.
  /// Mặc định:
  /// - Android emulator: 10.0.2.2
  /// - Android/iOS thiết bị thật: nên override bằng IP LAN của máy chạy backend
  /// - Các nền tảng khác: localhost
  static String get apiBaseUrl {
    const overrideBaseUrl = String.fromEnvironment('API_BASE_URL');
    if (overrideBaseUrl.isNotEmpty) {
      return _normalizeApiBaseUrl(overrideBaseUrl);
    }

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000';
    }

    return 'http://localhost:3000';
  }

  static String _normalizeApiBaseUrl(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return trimmed;
    }

    final uri = Uri.parse(trimmed);
    final host = uri.host.toLowerCase();
    final isNgrokHost = host.contains('ngrok-free.dev') || host.contains('ngrok.io');

    if (isNgrokHost && uri.scheme == 'http') {
      return uri.replace(scheme: 'https').toString();
    }

    return trimmed;
  }
  
  /// Timeout cho HTTP requests (giây)
  static const int requestTimeoutSeconds = 30;
  
  /// Delay giả lập cho mock API (tính bằng giây)
  /// Dùng để test loading UI
  static const int mockApiDelaySeconds = 1;
  
  // ===== APP CONFIGURATION =====
  
  /// Tên ứng dụng
  static const String appName = 'Job Seeker App';
  
  /// Phiên bản ứng dụng
  static const String appVersion = '1.0.0';
  
  /// Bật debug logging
  static const bool enableDebugLogging = true;
  
  // ===== FEATURE FLAGS =====
  
  /// Bật/tắt tính năng của ứng dụng
  static const bool enableNotifications = true;
  static const bool enableSocialLogin = false;
  static const bool enableProfileVerification = false;
  
  // ===== THEME CONFIGURATION =====
  
  /// Tên theme mặc định
  static const String defaultTheme = 'light';
  
  /// Ngôn ngữ mặc định
  static const String defaultLanguage = 'vi';
}

