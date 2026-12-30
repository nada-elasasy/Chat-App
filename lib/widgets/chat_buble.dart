import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scholar_chat/helper/show_snack_par.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/models/message.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});
  final Message message;

  @override
  Widget build(BuildContext context) => _Bubble(message: message, isMe: true);
}

class ChatBubbleforfriend extends StatelessWidget {
  const ChatBubbleforfriend({super.key, required this.message});
  final Message message;

  @override
  Widget build(BuildContext context) => _Bubble(message: message, isMe: false);
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.isMe});
  final Message message;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(20);
    final time = message.createdAt == null
        ? ''
        : TimeOfDay.fromDateTime(message.createdAt!).format(context);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () async {
          await Clipboard.setData(ClipboardData(text: message.message));
          if (context.mounted) showSnackBar(context, 'Message copied.');
        },
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          decoration: BoxDecoration(
            color: isMe ? kPrimaryColor : const Color(0xff006d84),
            borderRadius: BorderRadius.only(
              topLeft: radius,
              topRight: radius,
              bottomLeft: isMe ? radius : Radius.zero,
              bottomRight: isMe ? Radius.zero : radius,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isMe)
                Text(
                  message.name,
                  style: const TextStyle(color: Color(0xffc7ede6), fontSize: 12),
                ),
              Text(message.message, style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 4),
              Text(time,
                  style: const TextStyle(color: Colors.white70, fontSize: 10)),
            ],
          ),
        ),
      ),
    );
  }
}
