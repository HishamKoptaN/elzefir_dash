import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:alzefr_dash/features/notifications/present/view/widgets/notification_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

NotificationEntity _notification({
  bool read = false,
  NotificationType type = NotificationType.newOrder,
  String createdAt = '2026-12-09T10:30:00Z',
}) {
  return NotificationEntity(
    id: 'n1',
    title: 'طلب جديد',
    body: 'تم استلام طلب',
    createdAt: createdAt,
    read: read,
    type: type,
  );
}

Future<void> _pump(WidgetTester tester, NotificationEntity item) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => MaterialApp(
        home: Scaffold(body: NotificationItem(notification: item)),
      ),
    ),
  );
}

void main() {
  testWidgets('يعرض العنوان والجسم والوقت المنسق', (tester) async {
    await _pump(tester, _notification());

    expect(find.text('طلب جديد'), findsOneWidget);
    expect(find.text('تم استلام طلب'), findsOneWidget);
    expect(find.textContaining('09/12/2026'), findsOneWidget);
  });

  testWidgets('يتجاهل وقتاً غير صالح ولا ينفجر', (tester) async {
    await _pump(tester, _notification(createdAt: 'not-a-date'));

    expect(find.text('طلب جديد'), findsOneWidget);
    expect(find.textContaining('/'), findsNothing);
  });

  testWidgets('النقر يستدعي onTap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, _) => MaterialApp(
          home: Scaffold(
            body: NotificationItem(
              notification: _notification(read: true),
              onTap: () => tapped = true,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(NotificationItem));
    expect(tapped, isTrue);
  });
}
