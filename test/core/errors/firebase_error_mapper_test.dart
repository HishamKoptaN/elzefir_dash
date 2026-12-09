import 'package:alzefr_dash/core/errors/mappers/types/firebase_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final mapper = FirebaseErrorMapper();
  String messageFor(String code) {
    return mapper.map(FirebaseAuthException(code: code), null).message;
  }

  test('canHandle يعرف FirebaseAuthException فقط', () {
    expect(mapper.canHandle(FirebaseAuthException(code: 'x'), null), isTrue);
    expect(mapper.canHandle(StateError('x'), null), isFalse);
  });

  test('يترجم أكواد المصادقة الشائعة', () {
    expect(messageFor('user-not-found'), contains('لا يوجد حساب'));
    expect(messageFor('wrong-password'), contains('كلمة المرور'));
    expect(messageFor('invalid-credential'), contains('غير صحيحة'));
    expect(messageFor('too-many-requests'), contains('المحاولات'));
    expect(messageFor('network-request-failed'), contains('الإنترنت'));
    expect(messageFor('internal-error'), contains('داخلي'));
    expect(messageFor('multi-factor-auth-required'), contains('التحقق'));
    expect(messageFor('missing-password'), contains('كلمة المرور'));
    expect(messageFor('user-disabled'), contains('تعطيل'));
  });

  test('يستخدم رسالة عامة لكود غير معروف', () {
    expect(messageFor('something-new'), contains('غير متوقع'));
  });
}
