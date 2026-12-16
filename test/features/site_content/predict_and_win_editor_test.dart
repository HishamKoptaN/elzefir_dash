import 'dart:convert';

import 'package:alzefr_dash/features/site_content/present/controller/site_content_controller.dart';
import 'package:alzefr_dash/features/site_content/present/view/widgets/predict_and_win_editor.dart';
import 'package:alzefr_dash/features/site_content/present/view/widgets/predict_and_win_keys.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('toggle and match lines update controller settings', (tester) async {
    final controller = SiteContentController();
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, _) => MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: PredictAndWinEditor(controller: controller),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('predict-enabled')));
    await tester.pump();
    expect(controller.valueOf(PredictAndWinKeys.enabled), 'true');

    await tester.enterText(
      find.byKey(const ValueKey('predict-matches')),
      'م1 | الزفر | البحرية | الغد 19:00',
    );
    final matches = jsonDecode(
      controller.valueOf(PredictAndWinKeys.matches),
    ) as List;
    expect(matches.single['team1'], 'الزفر');
    expect(matches.single['team2'], 'البحرية');

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
