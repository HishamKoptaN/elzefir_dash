import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'home_view_fixture.dart';

void main() {
  testWidgets('يعرض عنوان لوحة التحكم والمحتوى', (tester) async {
    await pumpHomeView(tester);

    expect(find.text('لوحة التحكم'), findsOneWidget);
    expect(find.text('أسماك الزفر البحرية'), findsOneWidget);
    expect(find.text('محتوى'), findsOneWidget);
  });

  testWidgets('يعرض شارة عدد الإشعارات غير المقروءة', (tester) async {
    await pumpHomeView(
      tester,
      notifications: [
        [
          const NotificationEntity(id: '1', title: 'أ'),
          const NotificationEntity(id: '2', title: 'ب'),
        ],
      ],
    );
    await tester.pump();

    expect(
      find.descendant(of: find.byType(Badge), matching: find.text('2')),
      findsOneWidget,
    );
  });

  testWidgets('أزرار الإشعارات والملف الشخصي تنتقل للمسارات', (tester) async {
    await pumpHomeView(tester);

    await tester.tap(find.byTooltip('الإشعارات'));
    await tester.pumpAndSettle();
    expect(find.text('إشعارات'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('الملف الشخصي'));
    await tester.pumpAndSettle();
    expect(find.text('ملف'), findsOneWidget);
  });
}
