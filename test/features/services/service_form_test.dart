import 'package:alzefr_dash/features/services/domain/service_entity.dart';
import 'package:alzefr_dash/features/services/present/form/service_form.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

void main() {
  testWidgets('يرفض الحفظ بدون اسم ويُرجع الكيان بعد الإدخال', (tester) async {
    ServiceEntity? result;
    await pumpDashboard(
      tester,
      Builder(
        builder: (context) => Align(
          alignment: Alignment.topCenter,
          child: FilledButton(
            onPressed: () async {
              result = await showDialog<ServiceEntity>(
                context: context,
                builder: (_) => const ServiceForm(nextOrder: 0),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();
    expect(find.text('هذا الحقل مطلوب'), findsWidgets);
    expect(result, isNull);

    await tester.enterText(find.byType(TextFormField).first, 'تنظيف');
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();

    expect(result?.name, 'تنظيف');
    expect(result?.available, isTrue);
  });
}
