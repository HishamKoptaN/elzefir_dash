import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/use_cases/sign_up_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/bloc/sign_up_bloc.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/views/email_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

class _FakeSignUpRepo implements SignUpRepo {
  @override
  Future<ApiResult<void>> signUp({required SignUpReqEntity signUpReq}) async =>
      const ApiResult.success(data: null);
}

void main() {
  testWidgets('يعرض نصوص التحقق وخيار الخروج', (tester) async {
    await getIt.reset();
    final bloc = SignUpBloc(signUpUseCases: SignUpUseCases(_FakeSignUpRepo()));
    getIt.registerSingleton<SignUpBloc>(bloc);
    addTearDown(() async {
      await bloc.close();
      await getIt.reset();
    });

    await pumpDashboard(
      tester,
      const VerifyEmailView(),
      size: const Size(1440, 1600),
    );

    expect(find.text('التحقق من البريد الإلكتروني'), findsOneWidget);
    expect(find.textContaining('سوف نرسل لك رابط التحقق'), findsOneWidget);
    expect(find.text('إرسال رابط التحقق'), findsOneWidget);
    expect(find.text('تسجيل الخروج'), findsOneWidget);
  });
}
