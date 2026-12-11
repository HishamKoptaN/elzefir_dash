import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:flutter_test/flutter_test.dart';

import 'notifications_view_fixture.dart';

void main() {
  testWidgets('يعرض حالة الفراغ', (tester) async {
    await pumpNotifications(tester, [[]]);

    expect(find.text('لا توجد إشعارات بعد'), findsOneWidget);
  });

  testWidgets('يعرض الإشعارات وعدد غير المقروء', (tester) async {
    await pumpNotifications(tester, [
      [
        const NotificationEntity(id: '1', title: 'طلب جديد', body: 'جسم'),
        const NotificationEntity(
          id: '2',
          title: 'قديم',
          body: 'جسم',
          read: true,
        ),
      ],
    ]);

    expect(find.text('1 إشعار غير مقروء'), findsOneWidget);
    expect(find.text('طلب جديد'), findsOneWidget);
    expect(find.text('قديم'), findsOneWidget);
  });

  testWidgets('النقر على غير المقروء يعلّمه كمقروء', (tester) async {
    final repo = await pumpNotifications(tester, [
      [const NotificationEntity(id: '1', title: 'طلب جديد', body: 'جسم')],
    ]);

    await tester.tap(find.text('طلب جديد'));
    await tester.pump();

    expect(repo.markedRead, ['1']);
  });

  testWidgets('زر تحديد الكل يستدعي markAllAsRead', (tester) async {
    final repo = await pumpNotifications(tester, [
      [const NotificationEntity(id: '1', title: 'طلب جديد', body: 'جسم')],
    ]);

    await tester.tap(find.text('تحديد الكل كمقروءة'));
    await tester.pump();

    expect(repo.markAllCalls, 1);
  });
}
