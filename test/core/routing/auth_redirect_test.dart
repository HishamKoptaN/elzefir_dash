import 'package:alzefr_dash/core/routing/app_router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('يوجه المسجل من شاشة الدخول إلى اللوحة', () {
    expect(
      redirectAfterAuth(isAuthenticated: true, location: '/sign-in'),
      '/products',
    );
    expect(
      redirectAfterAuth(isAuthenticated: true, location: '/auth'),
      '/products',
    );
  });

  test('لا يوجه غير المسجل', () {
    expect(
      redirectAfterAuth(isAuthenticated: false, location: '/sign-in'),
      isNull,
    );
  });

  test('لا يغير مسار صفحات اللوحة', () {
    expect(
      redirectAfterAuth(isAuthenticated: true, location: '/services'),
      isNull,
    );
  });
}
