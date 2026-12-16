import 'package:alzefr_dash/features/home/present/widgets/footer/footer_desk_layout.dart';
import 'package:alzefr_dash/features/home/present/widgets/footer/footer_mobile_layout.dart';
import 'package:alzefr_dash/features/home/present/widgets/footer/footer_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

Future<void> _pump(WidgetTester tester, {Size size = const Size(1440, 1200)}) {
  return pumpDashboard(
    tester,
    const SingleChildScrollView(child: FooterWidget()),
    size: size,
  );
}

void main() {
  testWidgets('يعرض هوية المطعم والوصف وحقوق النشر', (tester) async {
    await _pump(tester);

    expect(find.text('مطعم أسماك الزفر'), findsWidgets);
    expect(find.textContaining('نقدم أشهى المأكولات البحرية'), findsOneWidget);
    expect(find.textContaining('جميع الحقوق محفوظة'), findsOneWidget);
  });

  testWidgets('على الشاشات الواسعة يعرض تخطيط الديسك', (tester) async {
    await _pump(tester);

    expect(find.byType(FooterDeskLayout), findsOneWidget);
    expect(find.byType(FooterMobileLayout), findsNothing);
  });

  testWidgets('على الهاتف يعرض التخطيط المحمول', (tester) async {
    await _pump(tester, size: const Size(360, 900));

    expect(find.byType(FooterMobileLayout), findsOneWidget);
    expect(find.byType(FooterDeskLayout), findsNothing);
    expect(find.text('ساعات العمل'), findsOneWidget);
  });
}
