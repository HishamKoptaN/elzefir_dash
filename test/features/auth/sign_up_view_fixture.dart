import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/entities/sign_up_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:alzefr_dash/features/auth/sign_up/domain/use_cases/sign_up_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/bloc/sign_up_bloc.dart';
import 'package:alzefr_dash/features/auth/sign_up/present/views/sign_up_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dashboard/dashboard_test_app.dart';

class _FakeSignUpRepo implements SignUpRepo {
  int calls = 0;
  ApiResult<void> result = const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> signUp({required SignUpReqEntity signUpReq}) async {
    calls++;
    return result;
  }
}

/// يهيّئ شاشة إنشاء الحساب ببلوك حقيقي ومستودع وهمي.
Future<(SignUpBloc, _FakeSignUpRepo)> pumpSignUpView(
  WidgetTester tester,
) async {
  await getIt.reset();
  final repo = _FakeSignUpRepo();
  final bloc = SignUpBloc(signUpUseCases: SignUpUseCases(repo));
  getIt.registerSingleton<SignUpBloc>(bloc);
  addTearDown(() async {
    await bloc.close();
    await getIt.reset();
  });
  await pumpDashboard(tester, const SignUpView(), size: const Size(1440, 1600));
  return (bloc, repo);
}

/// فشل مناسب لاختبار مسار الخطأ دون لمس AuthBloc.
ApiResult<void> signUpFailure(String message) =>
    ApiResult.failure(errorInfo: ErrorInfo(message: message));
