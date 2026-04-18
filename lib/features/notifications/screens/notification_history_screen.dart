import 'package:flutter/material.dart';

import 'package:app_dart/core/utils/auth_guard.dart';
import 'package:app_dart/features/notifications/services/notification_service.dart';

class NotificationHistoryScreen extends StatefulWidget {
  const NotificationHistoryScreen({Key? key}) : super(key: key);

  @override
  State<NotificationHistoryScreen> createState() => _NotificationHistoryScreenState();
}

class _NotificationHistoryScreenState extends State<NotificationHistoryScreen> {
  late Future<List<AppNotification>> _futureNotifications;

  @override
  void initState() {
    super.initState();
    _futureNotifications = NotificationService.fetchNotifications();
  }

  Future<void> _refresh() async {
    setState(() {
      _futureNotifications = NotificationService.fetchNotifications();
    });
    await _futureNotifications;
  }

  Future<void> _openNotification(AppNotification notification) async {
    if (!notification.isRead) {
      await NotificationService.markAsRead(notificationId: notification.id);
      if (mounted) {
        setState(() {
          _futureNotifications = NotificationService.fetchNotifications();
        });
      }
    }

    final route = notification.actionRoute;
    if (route != null && route.isNotEmpty && mounted) {
      try {
        Navigator.pushNamed(context, route);
      } catch (_) {
        Navigator.pushNamed(context, '/');
      }
    }
  }

  String _formatTimeAgo(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inSeconds < 60) return 'Vừa xong';
    if (diff.inMinutes < 60) return '${diff.inMinutes} phút trước';
    if (diff.inHours < 24) return '${diff.inHours} giờ trước';
    if (diff.inDays < 7) return '${diff.inDays} ngày trước';
    final day = time.day.toString().padLeft(2, '0');
    final month = time.month.toString().padLeft(2, '0');
    final year = time.year;
    return '$day/$month/$year';
  }

  IconData _iconByType(String type) {
    if (type.startsWith('job.')) return Icons.work_outline;
    if (type.startsWith('chat.')) return Icons.chat_bubble_outline;
    if (type.startsWith('application.')) return Icons.assignment_turned_in_outlined;
    if (type.startsWith('company.')) return Icons.business_outlined;
    if (type.startsWith('search.')) return Icons.search_outlined;
    if (type.startsWith('profile.')) return Icons.person_outline;
    return Icons.notifications_none;
  }

  Color _iconColorByType(String type) {
    if (type.startsWith('job.')) return const Color(0xFF16A34A);
    if (type.startsWith('chat.')) return const Color(0xFF2563EB);
    if (type.startsWith('application.')) return const Color(0xFF7C3AED);
    if (type.startsWith('company.')) return const Color(0xFF0F766E);
    if (type.startsWith('search.')) return const Color(0xFFF59E0B);
    if (type.startsWith('profile.')) return const Color(0xFF9333EA);
    return const Color(0xFF64748B);
  }

  @override
  Widget build(BuildContext context) {
    return AuthGuard(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Lịch sử thông báo'),
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: FutureBuilder<List<AppNotification>>(
          future: _futureNotifications,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        snapshot.error.toString().replaceFirst('Exception: ', ''),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _refresh,
                        child: const Text('Thử lại'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final notifications = snapshot.data ?? <AppNotification>[];
            if (notifications.isEmpty) {
              return RefreshIndicator(
                onRefresh: _refresh,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 180),
                    Center(child: Text('Chưa có thông báo nào')),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: notifications.length,
                itemBuilder: (context, index) => _buildNotificationItem(notifications[index]),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNotificationItem(AppNotification notification) {
    final iconColor = _iconColorByType(notification.type);

    return InkWell(
      onTap: () => _openNotification(notification),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.white : const Color(0xFFF8FAFF),
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(_iconByType(notification.type), color: iconColor, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: notification.isRead ? Colors.black87 : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notification.message,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatTimeAgo(notification.createdAt),
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(left: 8, top: 6),
                decoration: const BoxDecoration(
                  color: Color(0xFF2563EB),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

