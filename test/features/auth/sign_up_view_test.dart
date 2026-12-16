import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/use_cases/sign_up_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/bloc/sign_up_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

import 'sign_up_view_fixture.dart';

class _FakeRepo implements SignUpRepo {
  int calls = 0;

  @override
  Future<ApiResult<void>> signUp({required SignUpReqEntity signUpReq}) async {
    calls++;
    return ApiResult.failure(
      errorInfo: const ErrorInfo(message: 'البيانات غير صحيحة'),
    );
  }
}

void main() {
  testWidgets('يعرض حقول إنشاء الحساب', (tester) async {
    await pumpSignUpView(tester);

    for (final key in [
      'name_field',
      'email_field',
      'username_field',
      'password_field',
      'confirm_password_field',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget);
    }
  });

  test('فشل إنشاء الحساب يعيد الحالة المحملة بعد الرسالة', () async {
    final repo = _FakeRepo();
    final bloc = SignUpBloc(signUpUseCases: SignUpUseCases(repo));
    addTearDown(bloc.close);

    bloc.add(
      SignUpEvent.dataChanged(
        signUpReq: SignUpReqEntity(
          name: GenericFormInput.dirty(value: 'أحمد محمد'),
          email: EmailFormInput.dirty('user@example.com'),
          password: PasswordFormInput.dirty('Secret123'),
          confirmPassword: ConfirmPasswordFormInput.dirty(
            value: 'Secret123',
            password: 'Secret123',
          ),
        ),
      ),
    );
    await pumpEventQueue();
    bloc.add(const SignUpEvent.signUp());
    await pumpEventQueue();

    expect(repo.calls, 1);
    expect(
      bloc.state.maybeMap(loaded: (_) => true, orElse: () => false),
      isTrue,
    );
  });
}
