import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/helper/show_snack_par.dart';
import 'package:scholar_chat/models/message.dart';
import 'package:scholar_chat/screens/login_page.dart';
import 'package:scholar_chat/widgets/chat_buble.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  static String id = 'chatpage';

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _scroll = ScrollController();
  final _text = TextEditingController();
  final _messages =
      FirebaseFirestore.instance.collection(kMessagesCollections);
  late final String _email = FirebaseAuth.instance.currentUser?.email ?? '';
  late final _stream =
      _messages.orderBy(kCreatedAt, descending: true).snapshots();

  @override
  void dispose() {
    _scroll.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final value = _text.text.trim();
    if (value.isEmpty) return;
    _text.clear();
    if (_scroll.hasClients) {
      _scroll.animateTo(0,
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
    try {
      await _messages.add(
          {kMessage: value, kCreatedAt: DateTime.now(), 'id': _email});
    } catch (_) {
      if (mounted) showSnackBar(context, 'Message was not sent.');
    }
  }

  Future<void> _logout() async {
    Navigator.pushReplacementNamed(context, LoginPage.id);
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(kLogo, height: 40),
            const Text('Scholar Chat'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _stream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Could not load messages.'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list =
                    snapshot.data!.docs.map(Message.fromjson).toList();
                if (list.isEmpty) {
                  return const Center(child: Text('No messages yet.'));
                }
                return ListView.builder(
                  reverse: true,
                  controller: _scroll,
                  itemCount: list.length,
                  itemBuilder: (context, index) => list[index].id == _email
                      ? ChatBubble(message: list[index])
                      : ChatBubbleforfriend(message: list[index]),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: _text,
                maxLength: 500,
                onSubmitted: (_) => _send(),
                decoration: InputDecoration(
                  hintText: 'Send a message...',
                  counterText: '',
                  suffixIcon: IconButton(
                    onPressed: _send,
                    icon: const Icon(Icons.send, color: kPrimaryColor),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
