import 'package:alzefr_dash/features/services/present/services_feedback.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

Future<void> _pump(WidgetTester tester, Future<void> Function() action) {
  return pumpDashboard(
    tester,
    Builder(
      builder: (context) => TextButton(
        onPressed: () => context.guardServiceAction(action()),
        child: const Text('نفّذ'),
      ),
    ),
  );
}

void main() {
  testWidgets('يعرض رسالة خطأ عند فشل الإجراء', (tester) async {
    await _pump(tester, () => Future<void>.error(StateError('فشل الحفظ')));

    await tester.tap(find.text('نفّذ'));
    await tester.pumpAndSettle();

    expect(find.text('تعذّر إتمام العملية'), findsOneWidget);
    expect(find.textContaining('فشل الحفظ'), findsOneWidget);
  });

  testWidgets('لا يعرض شيئاً عند النجاح', (tester) async {
    await _pump(tester, () => Future<void>.value());

    await tester.tap(find.text('نفّذ'));
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsNothing);
  });
}
