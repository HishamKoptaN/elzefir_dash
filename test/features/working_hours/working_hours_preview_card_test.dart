import 'package:alzefr_dash/features/working_hours/domain/working_hours.dart';
import 'package:alzefr_dash/features/working_hours/present/widgets/preview/working_hours_preview_card.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

const _openAllDay = WorkingHours(
  days: {1, 2, 3, 4, 5, 6, 7},
  openMinutes: 0,
  closeMinutes: 1439,
);

const _closed = WorkingHours(days: {}, openMinutes: 540, closeMinutes: 1380);

void main() {
  testWidgets('يعرض حالة مفتوح وأيام الاستقبال والعطلة', (tester) async {
    await pumpDashboard(
      tester,
      const WorkingHoursPreviewCard(current: _openAllDay, saved: null),
    );

    expect(find.text('مفتوح الآن لاستقبال الطلبات'), findsOneWidget);
    expect(find.text('أيام الاستقبال:'), findsOneWidget);
    expect(find.text('أيام العطلة:'), findsOneWidget);
    expect(find.text('ساعات الاستقبال:'), findsOneWidget);
    expect(find.textContaining('المحفوظ حاليًا'), findsNothing);
  });

  testWidgets('يعرض مغلق الآن في أيام العطلة', (tester) async {
    await pumpDashboard(
      tester,
      const WorkingHoursPreviewCard(current: _closed, saved: null),
    );

    expect(find.text('مغلق الآن'), findsOneWidget);
  });

  testWidgets('يعرض الملخص المحفوظ عند وجوده', (tester) async {
    await pumpDashboard(
      tester,
      const WorkingHoursPreviewCard(
        current: _openAllDay,
        saved: WorkingHours.defaults,
      ),
    );

    expect(
      find.text(
        'المحفوظ حاليًا: ${formatWorkingHoursSummary(WorkingHours.defaults)}',
      ),
      findsOneWidget,
    );
  });
}
