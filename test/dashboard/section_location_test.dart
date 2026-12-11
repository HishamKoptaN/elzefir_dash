import 'package:alzefr_dash/features/home/present/widgets/dashboard_nav.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('يعرف مسارات الأقسام ومساراتها الفرعية', () {
    expect(DashboardNav.isSectionLocation('/products'), isTrue);
    expect(DashboardNav.isSectionLocation('/services'), isTrue);
    expect(DashboardNav.isSectionLocation('/products/upsert'), isTrue);
  });

  test('لا يعتبر الصفحات الفرعية المستقلة أقساماً', () {
    expect(DashboardNav.isSectionLocation('/notifications'), isFalse);
    expect(DashboardNav.isSectionLocation('/profile'), isFalse);
    expect(DashboardNav.isSectionLocation('/sign-in'), isFalse);
  });
}
