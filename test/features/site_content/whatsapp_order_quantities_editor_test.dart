import 'package:alzefr_dash/features/site_content/present/controller/site_content_controller.dart';
import 'package:alzefr_dash/features/site_content/present/view/widgets/whatsapp_order_quantities_editor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('يحفظ أسطر الكميات كما كتبها المشرف', (tester) async {
    final controller = SiteContentController();

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, _) => MaterialApp(
          home: Scaffold(
            body: WhatsAppOrderQuantitiesEditor(controller: controller),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(
      find.byType(TextFormField).first,
      'ربع كيلو | 0.25\nكيلو | 1',
    );

    expect(
      controller.valueOf(WhatsAppOrderQuantitiesEditor.settingKey),
      'ربع كيلو | 0.25\nكيلو | 1',
    );

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
