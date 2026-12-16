import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'route_guard.dart';

class EmailVerifiedGuard implements RouteGuard {
  @override
  String? redirect(BuildContext context, GoRouterState state) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return '/sign-in';
    }
    if (!user.emailVerified) {
      return '/verify-email';
    }
    return null;
  }
}
