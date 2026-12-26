import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scholar_chat/constants.dart';

class Message {
  final String message;
  final String id;
  final DateTime? createdAt;

  Message(this.message, this.id, this.createdAt);

  factory Message.fromjson(dynamic jsonData) {
    final data = jsonData.data() as Map<String, dynamic>;
    return Message(
      data[kMessage] ?? '',
      data['id'] ?? '',
      (data[kCreatedAt] as Timestamp?)?.toDate(),
    );
  }
}
