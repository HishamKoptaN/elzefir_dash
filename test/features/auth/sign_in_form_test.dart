import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_in/data/models/email_res_model.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/repo/sign_in_repo.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/use_cases/sign_in_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_in/present/blocs/bloc/sign_in_bloc.dart';
import 'package:alzefr_dash/features/auth/sign_in/present/views/widgets/sign_in_form.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formz/formz.dart';

import '../../dashboard/dashboard_test_app.dart';

class _FakeRepo implements SignInRepo {
  @override
  Future<ApiResult<void>> signIn({required SignInReqEntity signIn}) async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<EmailResModel>> getEmail({required String username}) async =>
      const ApiResult.success(data: null);
}

void main() {
  testWidgets('كتابة البريد وكلمة المرور تحفظ الاثنين وتفعّل النموذج', (
    tester,
  ) async {
    await getIt.reset();
    final bloc = SignInBloc(signInUseCases: SignInUseCases(_FakeRepo()));
    getIt.registerSingleton<SignInBloc>(bloc);
    addTearDown(() async {
      await bloc.close();
      await getIt.reset();
    });

    await pumpDashboard(
      tester,
      SignInForm(
        signIn: SignInReqEntity(),
        formzSubmissionStatus: FormzSubmissionStatus.initial,
      ),
      size: const Size(1440, 1600),
    );

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), 'admin@gmail.com');
    await tester.pump();
    await tester.enterText(fields.at(1), 'password');
    await tester.pump();
    await tester.pump();

    final loaded = bloc.state.maybeWhen(
      loaded: (signIn, status) => (signIn, status),
      orElse: () => null,
    );
    expect(loaded, isNotNull);
    expect(loaded!.$1.email?.value, 'admin@gmail.com');
    expect(loaded.$1.password?.value, 'password');
    expect(loaded.$2, FormzSubmissionStatus.success);
  });
}
