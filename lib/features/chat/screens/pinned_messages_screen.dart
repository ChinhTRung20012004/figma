import 'package:flutter/material.dart';

import 'package:app_dart/core/theme/app_theme.dart';
import 'package:app_dart/core/utils/auth_guard.dart';
import 'package:app_dart/features/chat/services/chat_service.dart';

class PinnedMessagesScreen extends StatefulWidget {
  const PinnedMessagesScreen({Key? key}) : super(key: key);

  @override
  State<PinnedMessagesScreen> createState() => _PinnedMessagesScreenState();
}

class _PinnedMessagesScreenState extends State<PinnedMessagesScreen> {
  late Future<List<ChatConversation>> _futurePinned;
  bool _didMutate = false;

  @override
  void initState() {
    super.initState();
    _futurePinned = ChatService.fetchPinnedConversations();
  }

  @override
  Widget build(BuildContext context) {
    return AuthGuard(
      child: WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pop(_didMutate);
          return false;
        },
        child: Scaffold(
          backgroundColor: AppTheme.veryLightGray,
          appBar: AppBar(
            title: const Text('Tin nhắn đã ghim'),
            centerTitle: true,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _futurePinned = ChatService.fetchPinnedConversations();
                  });
                },
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: FutureBuilder<List<ChatConversation>>(
            future: _futurePinned,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(snapshot.error.toString().replaceFirst('Exception: ', ''), textAlign: TextAlign.center),
                  ),
                );
              }

              final conversations = snapshot.data ?? [];
              if (conversations.isEmpty) {
                return const Center(child: Text('Chưa có hội thoại nào được ghim'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: conversations.length,
                itemBuilder: (context, index) => _buildPinnedMessage(conversations[index]),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPinnedMessage(ChatConversation conversation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(8),
        color: Colors.blue[50],
      ),
      child: Row(
        children: [
          const Icon(Icons.push_pin, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(conversation.companyName, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  conversation.lastMessageTime.isEmpty ? 'Vừa xong' : conversation.lastMessageTime,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 20),
            onPressed: () async {
              await ChatService.pinConversation(conversationId: conversation.id, pinned: false);
              if (!mounted) return;
              setState(() {
                _didMutate = true;
                _futurePinned = ChatService.fetchPinnedConversations();
              });
            },
          ),
        ],
      ),
    );
  }
}

