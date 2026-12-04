import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'utils/snackbars.dart';

class _ChatMessage {
  const _ChatMessage(this.text, {required this.isMe, required this.time});

  final String text;
  final bool isMe;
  final String time;
}

/// GD 12 · Màn hình Trò chuyện
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  static const _autoReplies = [
    'Cảm ơn bạn, mình đã nhận được tin nhắn.',
    'Bạn đợi mình một chút để kiểm tra nhé.',
    'ShopEasy luôn sẵn sàng hỗ trợ bạn 24/7.',
  ];

  final _input = TextEditingController();
  final _scroll = ScrollController();
  int _replyIndex = 0;

  // Tin mới nhất nằm đầu danh sách (vì ListView dùng reverse: true).
  final List<_ChatMessage> _messages = [
    const _ChatMessage('Đơn của bạn đang được đóng gói, dự kiến giao trong 2 giờ tới.', isMe: false, time: '09:03'),
    const _ChatMessage('Đơn này khi nào giao tới vậy? Mình đặt từ hôm qua rồi, hy vọng không phải chờ quá lâu.', isMe: true, time: '09:02'),
    const _ChatMessage('Bạn vui lòng chờ chút để mình kiểm tra nhé.', isMe: false, time: '09:02'),
    const _ChatMessage('Mình muốn hỏi về đơn hàng #DH-2026-0148', isMe: true, time: '09:01'),
    const _ChatMessage('Xin chào! ShopEasy có thể giúp gì cho bạn?', isMe: false, time: '09:00'),
  ];

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  String _timeNow() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    setState(() => _messages.insert(0, _ChatMessage(text, isMe: true, time: _timeNow())));
    _input.clear();
    _scrollToBottom();
    Future.delayed(const Duration(seconds: 1), _autoReply);
  }

  void _autoReply() {
    if (!mounted) return;
    final reply = _autoReplies[_replyIndex++ % _autoReplies.length];
    setState(() => _messages.insert(0, _ChatMessage(reply, isMe: false, time: _timeNow())));
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
        title: const _ChatTitle(),
        actions: [
          IconButton(
            tooltip: 'Gọi hỗ trợ',
            icon: const Icon(Icons.phone_outlined),
            onPressed: () => showAppSnackBar(context, 'Chức năng gọi sẽ được bổ sung sau'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              controller: _scroll,
              padding: const EdgeInsets.all(AppSizes.s16),
              itemCount: _messages.length + 1,
              itemBuilder: (context, index) {
                if (index == _messages.length) return const _DayLabel();
                return _Bubble(message: _messages[index]);
              },
            ),
          ),
          _InputBar(controller: _input, onSend: _send),
        ],
      ),
    );
  }
}

class _ChatTitle extends StatelessWidget {
  const _ChatTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.softBlueBgOf(context),
          child: const Icon(Icons.support_agent, color: AppColors.primary),
        ),
        const SizedBox(width: AppSizes.s12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hỗ trợ ShopEasy',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: AppSizes.fontSubtitle,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 8,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                    ),
                  ),
                  SizedBox(width: AppSizes.s4),
                  Text(
                    'Đang hoạt động',
                    style: TextStyle(fontSize: AppSizes.fontCaption, color: AppColors.success),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayLabel extends StatelessWidget {
  const _DayLabel();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.s16),
      child: Center(
        child: Text(
          'Hôm nay',
          style: TextStyle(
            fontSize: AppSizes.fontCaption,
            color: AppColors.textSecondaryOf(context),
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    final maxWidth = MediaQuery.sizeOf(context).width * 0.75;
    final textColor = isMe ? Colors.white : AppColors.textPrimaryOf(context);
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSizes.s8),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: isMe ? AppColors.primary : AppColors.surfaceVariantOf(context),
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.s12, vertical: AppSizes.s8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(message.text, style: TextStyle(color: textColor, fontSize: AppSizes.fontBody)),
                  const SizedBox(height: AppSizes.s4),
                  Text(
                    message.time,
                    style: TextStyle(
                      fontSize: 10,
                      color: isMe ? Colors.white70 : AppColors.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        borderSide: BorderSide.none,
      );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceOf(context),
        boxShadow: [
          BoxShadow(color: AppColors.shadowOf(context), blurRadius: 8, offset: const Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.s8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onSend(),
                  style: TextStyle(color: AppColors.textPrimaryOf(context)),
                  decoration: InputDecoration(
                    hintText: 'Nhập tin nhắn...',
                    filled: true,
                    fillColor: AppColors.surfaceVariantOf(context),
                    contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
                    border: _border,
                    enabledBorder: _border,
                    focusedBorder: _border,
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.s8),
              IconButton.filled(
                tooltip: 'Gửi',
                onPressed: onSend,
                style: IconButton.styleFrom(backgroundColor: AppColors.primary),
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
