import 'package:alzefr_dash/features/profile/present/views/widgets/profile_card_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

Future<void> _pump(
  WidgetTester tester, {
  bool isEditing = false,
  Function(String)? onNameChanged,
  Function(String)? onUserNameChanged,
  VoidCallback? onImageSelected,
}) {
  return pumpDashboard(
    tester,
    ProfileCardWidget(
      name: 'أحمد محمد',
      username: 'ahmed',
      isEditing: isEditing,
      onNameChanged: onNameChanged,
      onUserNameChanged: onUserNameChanged,
      onImageSelected: onImageSelected,
    ),
    size: const Size(1440, 1400),
  );
}

void main() {
  testWidgets('يعرض الاسم واسم المستخدم في وضع العرض', (tester) async {
    await _pump(tester);

    expect(find.text('أحمد محمد'), findsOneWidget);
    expect(find.text('ahmed'), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
    expect(find.byIcon(Icons.camera_alt), findsNothing);
  });

  testWidgets('وضع التحرير يعرض الحقول ويستدعي callbacks', (tester) async {
    final names = <String>[];
    final usernames = <String>[];
    await _pump(
      tester,
      isEditing: true,
      onNameChanged: names.add,
      onUserNameChanged: usernames.add,
    );

    expect(find.byType(TextFormField), findsNWidgets(2));

    await tester.enterText(find.byType(TextFormField).first, 'أحمد علي');
    await tester.enterText(find.byType(TextFormField).last, 'ahmed_ali');

    expect(names, ['أحمد علي']);
    expect(usernames, ['ahmed_ali']);
  });

  testWidgets('زر الكاميرا يستدعي onImageSelected', (tester) async {
    var selected = false;
    await _pump(
      tester,
      isEditing: true,
      onImageSelected: () => selected = true,
    );

    final camera = find.byIcon(Icons.camera_alt);
    expect(camera, findsOneWidget);
    await tester.tap(camera);
    expect(selected, isTrue);
  });
}
