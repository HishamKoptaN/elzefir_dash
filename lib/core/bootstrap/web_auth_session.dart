import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../features/auth/auth/present/blocs/auth_bloc/auth_bloc.dart';
import '../di/dependency_injection.dart';

/// يستعيد جلسة Firebase Auth الموجودة على الويب قبل تشغيل الواجهة.
Future<void> restoreWebAuthSession() async {
  if (!kIsWeb || FirebaseAuth.instance.currentUser == null) return;
  // الجلسة موجودة في Firebase Auth، والبوابة تعتمد عليها وحدها.
  getIt<AuthBloc>().add(const AuthEvent.emitAuthenticated());
}
