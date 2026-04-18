import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:app_dart/core/utils/config.dart';
import 'package:app_dart/features/auth/services/auth_service.dart';

class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.actionRoute,
    required this.isRead,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    final createdRaw = json['createdAt'] ?? json['created_at'];
    final createdAt = DateTime.tryParse(createdRaw?.toString() ?? '')?.toLocal() ?? DateTime.now();

    return AppNotification(
      id: _toInt(json['id']),
      type: (json['type'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      actionRoute: json['actionRoute']?.toString(),
      isRead: _toBool(json['isRead'] ?? json['is_read']),
      createdAt: createdAt,
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static bool _toBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value?.toString().toLowerCase();
    return text == 'true' || text == '1';
  }

  final int id;
  final String type;
  final String title;
  final String message;
  final String? actionRoute;
  final bool isRead;
  final DateTime createdAt;
}

class NotificationService {
  static const Duration _timeout = Duration(seconds: AppConfig.requestTimeoutSeconds);

  static Future<List<AppNotification>> fetchNotifications({
    int limit = 100,
    bool unreadOnly = false,
  }) async {
    final response = await http
        .get(
          Uri.parse('${AuthService.baseUrl}/notifications?limit=$limit&unread=${unreadOnly ? 1 : 0}'),
          headers: await _authHeaders(),
        )
        .timeout(_timeout);

    final json = _parseMap(response.body);
    if (response.statusCode != 200 || json['success'] != true) {
      throw Exception((json['message'] ?? 'Không thể tải thông báo').toString());
    }

    final data = json['data'];
    if (data is! List) return <AppNotification>[];

    return data
        .whereType<Map<String, dynamic>>()
        .map(AppNotification.fromJson)
        .toList();
  }

  static Future<void> markAsRead({
    required int notificationId,
    bool isRead = true,
  }) async {
    final response = await http
        .patch(
          Uri.parse('${AuthService.baseUrl}/notifications/$notificationId/read'),
          headers: await _authHeaders(),
          body: jsonEncode({'isRead': isRead}),
        )
        .timeout(_timeout);

    final json = _parseMap(response.body);
    if (response.statusCode != 200 || json['success'] != true) {
      throw Exception((json['message'] ?? 'Không thể cập nhật trạng thái thông báo').toString());
    }
  }

  static Future<Map<String, String>> _authHeaders() async {
    final token = await AuthService.getSavedToken();
    if (token == null || token.isEmpty) {
      throw Exception('Phiên đăng nhập đã hết. Vui lòng đăng nhập lại.');
    }

    return <String, String>{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Map<String, dynamic> _parseMap(String source) {
    try {
      final data = jsonDecode(source);
      if (data is Map<String, dynamic>) {
        return data;
      }
      return <String, dynamic>{};
    } catch (_) {
      return <String, dynamic>{};
    }
  }
}

