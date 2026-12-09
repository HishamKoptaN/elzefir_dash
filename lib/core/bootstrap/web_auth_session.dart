import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../features/auth/auth/present/blocs/auth_bloc/auth_bloc.dart';
import '../di/dependency_injection.dart';

/// يستعيد جلسة Firebase Auth على الويب قبل تشغيل الواجهة.
Future<void> restoreWebAuthSession() async {
  if (!kIsWeb || FirebaseAuth.instance.currentUser == null) return;
  final completer = Completer<void>();
  getIt<AuthBloc>().add(AuthEvent.authToken(onComplete: completer));
  await completer.future.timeout(const Duration(seconds: 10), onTimeout: () {});
}
