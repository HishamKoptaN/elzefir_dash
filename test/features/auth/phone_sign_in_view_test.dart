import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_in/data/models/email_res_model.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/repo/sign_in_repo.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/use_cases/sign_in_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_in/present/blocs/bloc/sign_in_bloc.dart';
import 'package:alzefr_dash/features/auth/sign_in/present/views/phone_sign_in_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

class _FakeSignInRepo implements SignInRepo {
  @override
  Future<ApiResult<void>> signIn({required SignInReqEntity signIn}) async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<EmailResModel>> getEmail({required String username}) async =>
      const ApiResult.success(data: null);
}

void main() {
  testWidgets('يعرض نصوص الدخول برقم الهاتف', (tester) async {
    await getIt.reset();
    final bloc = SignInBloc(signInUseCases: SignInUseCases(_FakeSignInRepo()));
    getIt.registerSingleton<SignInBloc>(bloc);
    addTearDown(() async {
      await bloc.close();
      await getIt.reset();
    });

    await pumpDashboard(
      tester,
      const PhoneSignInView(),
      size: const Size(1440, 1600),
    );

    expect(find.textContaining('تسجيل الدخول برقم الهاتف'), findsWidgets);
    expect(find.textContaining('سوف نرسل لك'), findsOneWidget);
    expect(find.text('رقم الهاتف'), findsWidgets);
    expect(find.text('ارسال الكود'), findsOneWidget);
  });
}
