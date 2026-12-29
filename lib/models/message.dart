import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scholar_chat/constants.dart';

class Message {
  final String message;
  final String uid;
  final String name;
  final DateTime? createdAt;

  Message(this.message, this.uid, this.name, this.createdAt);

  factory Message.fromjson(dynamic jsonData) {
    final data = jsonData.data() as Map<String, dynamic>;
    return Message(
      data[kMessage] ?? '',
      data['uid'] ?? '',
      data['name'] ?? 'User',
      (data[kCreatedAt] as Timestamp?)?.toDate(),
    );
  }
}
