import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/helper/date_label.dart';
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
  final User? _user = FirebaseAuth.instance.currentUser;
  static const _pageSize = 50;
  int _limit = _pageSize;
  int _loaded = 0;
  late Stream<QuerySnapshot> _stream = _query();

  Stream<QuerySnapshot> _query() => _messages
      .orderBy(kCreatedAt, descending: true)
      .limit(_limit)
      .snapshots();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_loadOlder);
  }

  // The list is reversed, so the far end holds the oldest messages.
  void _loadOlder() {
    if (_scroll.position.extentAfter < 200 && _loaded >= _limit) {
      setState(() {
        _limit += _pageSize;
        _stream = _query();
      });
    }
  }

  // Never fall back to the email: it must not be stored with messages.
  String get _name {
    final name = _user?.displayName?.trim() ?? '';
    return name.isEmpty ? 'User ${_user?.uid.substring(0, 4)}' : name;
  }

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
      await _messages.add({
        kMessage: value,
        kCreatedAt: FieldValue.serverTimestamp(),
        'uid': _user?.uid,
        'name': _name,
      });
    } catch (_) {
      if (!mounted) return;
      if (_text.text.isEmpty) _text.text = value;
      showSnackBar(context, 'Message was not sent.');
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
                _loaded = list.length;
                if (list.isEmpty) {
                  return const Center(child: Text('No messages yet.'));
                }
                return ListView.builder(
                  reverse: true,
                  controller: _scroll,
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final message = list[index];
                    final bubble = message.uid == _user?.uid
                        ? ChatBubble(message: message)
                        : ChatBubbleforfriend(message: message);
                    // A message still being sent has no server time yet.
                    final date = message.createdAt ?? DateTime.now();
                    final older = index + 1 < list.length
                        ? list[index + 1].createdAt
                        : null;
                    if (older != null && daysBetween(older, date) == 0) {
                      return bubble;
                    }
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            dateLabel(context, date),
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                        ),
                        bubble,
                      ],
                    );
                  },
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
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                textCapitalization: TextCapitalization.sentences,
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
