import 'package:alzefr_dash/features/auth/widgets/custom_auth_text_form_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

Future<void> _pump(
  WidgetTester tester, {
  String? Function(String?)? validator,
  void Function(String?)? onChanged,
  bool obscureText = false,
  IconData? suffixIcon,
  VoidCallback? onToggleObscure,
  String? message,
  AuthMessageType? authMessageType,
  int? maxLength,
}) {
  return pumpDashboard(
    tester,
    Center(
      child: CustomAuthTextFormField(
        initialValue: null,
        onChanged: onChanged,
        hintText: 'البريد الإلكتروني',
        prefixIcon: Icons.email_outlined,
        suffixIcon: suffixIcon,
        obscureText: obscureText,
        onToggleObscure: onToggleObscure,
        validator: validator,
        message: message,
        authMessageType: authMessageType,
        maxLength: maxLength,
      ),
    ),
  );
}

void main() {
  testWidgets('يعرض الـ hint ويستدعي onChanged عند الكتابة', (tester) async {
    final changes = <String?>[];
    await _pump(tester, onChanged: changes.add);

    expect(find.text('البريد الإلكتروني'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'user@example.com');
    expect(changes, ['user@example.com']);
  });

  testWidgets('زر العين يستدعي onToggleObscure', (tester) async {
    var toggled = false;
    await _pump(
      tester,
      obscureText: true,
      suffixIcon: Icons.visibility_outlined,
      onToggleObscure: () => toggled = true,
    );

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    expect(toggled, isTrue);
  });

  testWidgets('يعرض خطأ المدقق بعد فقدان التركيز', (tester) async {
    await _pump(
      tester,
      validator: (value) => (value ?? '').isEmpty ? 'هذا الحقل مطلوب' : null,
    );
    expect(find.text('هذا الحقل مطلوب'), findsNothing);

    await tester.tap(find.byType(TextFormField));
    await tester.pump();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    expect(find.text('هذا الحقل مطلوب'), findsOneWidget);
    expect(find.byIcon(Icons.error), findsOneWidget);
  });

  testWidgets('يعرض رسالة النجاح بأيقونة صح', (tester) async {
    await _pump(
      tester,
      message: 'تم التحقق',
      authMessageType: AuthMessageType.success,
    );

    expect(find.text('تم التحقق'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.error), findsNothing);
  });
}
