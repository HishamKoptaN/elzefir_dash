import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/core/widgets/feedback/error_content_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'profile_view_fixture.dart';

void main() {
  testWidgets('يعرض بيانات الملف بعد التحميل', (tester) async {
    await pumpProfileView(tester);
    expect(find.text('أحمد محمد'), findsWidgets);
    expect(find.text('ahmed'), findsWidgets);
    expect(find.text('تعديل'), findsWidgets);
  });

  testWidgets('فشل التحميل يعرض رسالة الخطأ', (tester) async {
    await pumpProfileView(
      tester,
      result: ApiResult.failure(
        errorInfo: const ErrorInfo(message: 'تعذّر تحميل الملف'),
      ),
    );

    expect(find.byType(CustomErrorWidget), findsOneWidget);
    expect(find.text('تعذّر تحميل الملف'), findsOneWidget);
  });

  testWidgets('زر التعديل يفعّل الحقول والإلغاء يعيدها', (tester) async {
    await pumpProfileView(tester);

    final edit = find.byIcon(Icons.edit_rounded).last;
    await tester.ensureVisible(edit);
    await tester.pump();
    await tester.tap(edit);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsWidgets);
    expect(find.text('حفظ التغييرات'), findsOneWidget);

    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNothing);
    expect(find.text('تعديل'), findsWidgets);
  });
}
