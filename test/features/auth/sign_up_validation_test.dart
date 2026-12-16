import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/bloc/sign_up_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

import 'sign_up_view_fixture.dart';

SignUpReqEntity _validReq({String confirm = 'Secret123!'}) {
  return SignUpReqEntity(
    name: GenericFormInput.dirty(value: 'أحمد محمد'),
    email: EmailFormInput.dirty('user@example.com'),
    password: PasswordFormInput.dirty('Secret123!'),
    confirmPassword: ConfirmPasswordFormInput.dirty(
      value: confirm,
      password: 'Secret123!',
    ),
    isValidNumber: true,
  );
}

ElevatedButton _createButton(WidgetTester tester) {
  return tester.widget<ElevatedButton>(find.byKey(const Key('signIn_button')));
}

void main() {
  testWidgets('زر الإنشاء يتفعّل بالبيانات الصالحة ويرسل الطلب', (
    tester,
  ) async {
    final (bloc, repo) = await pumpSignUpView(tester);
    repo.result = ApiResult.failure(
      errorInfo: const ErrorInfo(message: 'تعذّر إنشاء الحساب'),
    );

    bloc.add(SignUpEvent.dataChanged(signUpReq: _validReq()));
    await tester.pump();
    await tester.pump();
    expect(_createButton(tester).onPressed, isNotNull);

    final button = find.byKey(const Key('signIn_button'));
    await tester.ensureVisible(button);
    await tester.pump();
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(repo.calls, 1);
    expect(find.text('تعذّر إنشاء الحساب'), findsWidgets);
  });

  testWidgets('تأكيد كلمة المرور غير المطابق يعطّل الزر', (tester) async {
    final (bloc, _) = await pumpSignUpView(tester);

    bloc.add(
      SignUpEvent.dataChanged(signUpReq: _validReq(confirm: 'Different1')),
    );
    await tester.pump();

    expect(_createButton(tester).onPressed, isNull);
  });
}
