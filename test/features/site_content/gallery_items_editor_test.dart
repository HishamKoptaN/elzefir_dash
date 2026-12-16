import 'dart:convert';

import 'package:alzefr_dash/features/site_content/present/controller/site_content_controller.dart';
import 'package:alzefr_dash/features/site_content/present/view/widgets/gallery_items_editor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('يحذف caption القديمة ويحفظ image/title فقط', (tester) async {
    final controller = SiteContentController();
    controller.setValue(
      GalleryItemsEditor.settingKey,
      jsonEncode([
        {'image': 'a', 'title': 'b', 'caption': 'old'},
      ]),
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, _) => MaterialApp(
          home: Scaffold(body: GalleryItemsEditor(controller: controller)),
        ),
      ),
    );
    await tester.pump();

    var textField = tester.widget<TextFormField>(find.byType(TextFormField).first);
    expect(textField.controller!.text, 'a | b');

    await tester.enterText(find.byType(TextFormField).first, 'c | d');
    final saved =
        jsonDecode(controller.valueOf(GalleryItemsEditor.settingKey)) as List;

    expect(saved.single, {'image': 'c', 'title': 'd'});
    expect(saved.single.toString().contains('caption'), isFalse);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
