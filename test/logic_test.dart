import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scholar_chat/helper/auth_error.dart';
import 'package:scholar_chat/helper/date_label.dart';
import 'package:scholar_chat/helper/validators.dart';
import 'package:scholar_chat/models/message.dart';

class _Doc {
  Map<String, dynamic> data() => {
        'message': 'hi',
        'uid': 'u1',
        'name': 'Nada',
        'createdAt': Timestamp.fromDate(DateTime(2026)),
      };
}

void main() {
  test('validates email and password', () {
    expect(validateEmail('a@b.com'), isNull);
    expect(validateEmail('abc'), isNotNull);
    expect(validatePassword(''), isNotNull);
    expect(validatePassword('123', minLength: 6), isNotNull);
    expect(validatePassword('123456', minLength: 6), isNull);
  });

  test('explains a wrong password', () {
    expect(authErrorMessage('wrong-password'), 'Wrong email or password.');
  });

  test('counts calendar days, not hours', () {
    expect(daysBetween(DateTime(2026, 1, 1, 23), DateTime(2026, 1, 2, 1)), 1);
    expect(daysBetween(DateTime(2026, 1, 1, 1), DateTime(2026, 1, 1, 23)), 0);
  });

  test('reads a message document', () {
    final message = Message.fromjson(_Doc());
    expect(message.message, 'hi');
    expect(message.uid, 'u1');
    expect(message.name, 'Nada');
    expect(message.createdAt, DateTime(2026));
  });
}
