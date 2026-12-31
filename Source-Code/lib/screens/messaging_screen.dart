import 'package:material_ui/material_ui.dart';

import '../models/chat_message.dart';
import '../services/local_storage_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/kolam_pattern.dart';

/// In-app messaging interface where artisans and learners communicate about
/// traditional skill lessons and mentorship.
class MessagingScreen extends StatefulWidget {
  const MessagingScreen({
    super.key,
    required this.currentUserName,
    required this.currentUserRole,
    this.storageService = const LocalStorageService(),
  });

  final String currentUserName;
  final String currentUserRole;
  final LocalStorageService storageService;

  @override
  State<MessagingScreen> createState() => _MessagingScreenState();
}

class _MessagingScreenState extends State<MessagingScreen> {
  final TextEditingController _messageController = TextEditingController();
  List<ChatMessage> _messages = const [];
  String _selectedTopic = 'Mentorship';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _loadMessages() async {
    final loaded = await widget.storageService.loadChatMessages();
    if (!mounted) {
      return;
    }
    setState(() {
      _messages = loaded;
      _loading = false;
    });
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) {
      return;
    }
    final message = ChatMessage(
      id: 'msg-${DateTime.now().millisecondsSinceEpoch}',
      senderName: widget.currentUserName,
      senderRole: widget.currentUserRole,
      topic: _selectedTopic,
      body: text,
      sentAt: DateTime.now().toUtc(),
    );

    final updated = [..._messages, message];
    _messageController.clear();
    setState(() => _messages = updated);
    await widget.storageService.saveChatMessages(updated);
    await widget.storageService.pushNotification(
      type: 'Message',
      title: 'New $_selectedTopic message',
      body: '${widget.currentUserName}: $text',
    );
  }

  String _formatTime(DateTime timestamp) {
    final local = timestamp.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: Column(
          children: [
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _messages.isEmpty
                      ? const EmptyStateView(
                          icon: Icons.chat_bubble_outline,
                          title: 'Start a conversation',
                          message:
                              'Ask about traditional skill lessons, required materials, or mentorship guidance.',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final msg = _messages[index];
                            final isMine =
                                msg.senderName == widget.currentUserName &&
                                    msg.senderRole == widget.currentUserRole;
                            return Align(
                              alignment: isMine
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                constraints: const BoxConstraints(maxWidth: 300),
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isMine
                                      ? colors.primary
                                      : colors.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(18),
                                  border: isMine
                                      ? null
                                      : Border.all(color: colors.outline),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '${msg.senderName} · ${msg.senderRole}',
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: isMine
                                                ? colors.onPrimary
                                                    .withValues(alpha: 0.85)
                                                : colors.primary,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          msg.topic,
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: isMine
                                                ? colors.onPrimary
                                                    .withValues(alpha: 0.72)
                                                : colors.secondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      msg.body,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                        color: isMine
                                            ? colors.onPrimary
                                            : colors.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatTime(msg.sentAt),
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                        fontSize: 10,
                                        color: isMine
                                            ? colors.onPrimary
                                                .withValues(alpha: 0.7)
                                            : colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  border: Border(top: BorderSide(color: colors.outline)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: ['Mentorship', 'Lesson'].map((topic) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(topic),
                            selected: _selectedTopic == topic,
                            onSelected: (_) =>
                                setState(() => _selectedTopic = topic),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _sendMessage(),
                            decoration: const InputDecoration(
                              hintText: 'Write a message...',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          tooltip: 'Send message',
                          onPressed: _sendMessage,
                          icon: const Icon(Icons.send),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
