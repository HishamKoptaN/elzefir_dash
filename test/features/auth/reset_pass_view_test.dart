import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/reset_password/domain/entities/reset_pass_entity.dart';
import 'package:alzefr_dash/features/auth/reset_password/domain/repo/reset_pass_repo.dart';
import 'package:alzefr_dash/features/auth/reset_password/domain/usecases/reset_pass_usecases.dart';
import 'package:alzefr_dash/features/auth/reset_password/present/bloc/reset_pass_bloc.dart';
import 'package:alzefr_dash/features/auth/reset_password/present/views/reset_pass_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

import '../../dashboard/dashboard_test_app.dart';

class _FakeResetPassRepo implements ResetPassRepo {
  int calls = 0;
  ApiResult<void> result = const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> resetPass({
    required String oldPassword,
    required String newPassword,
  }) async {
    calls++;
    return result;
  }
}

Future<(ResetPassBloc, _FakeResetPassRepo)> _createBloc() async {
  await getIt.reset();
  final repo = _FakeResetPassRepo();
  final bloc = ResetPassBloc(ResetPassUseCases(repo));
  getIt.registerSingleton<ResetPassBloc>(bloc);
  addTearDown(() async {
    await bloc.close();
    await getIt.reset();
  });
  return (bloc, repo);
}

ResetPassEntity _entity({String confirm = 'Secret123!'}) {
  return ResetPassEntity(
    oldPassword: PasswordFormInput.dirty('OldSecret1!'),
    newPassword: PasswordFormInput.dirty('Secret123!'),
    confirmPassword: PasswordFormInput.dirty(confirm),
  );
}

void main() {
  testWidgets('يعرض حقول كلمة المرور الثلاثة', (tester) async {
    await _createBloc();
    await pumpDashboard(
      tester,
      const ResetPassView(),
      size: const Size(1440, 1600),
    );

    expect(find.byKey(const Key('oldPassword_field')), findsOneWidget);
    expect(find.byKey(const Key('newPassword_field')), findsOneWidget);
    expect(find.byKey(const Key('confirmPassword_field')), findsOneWidget);
  });

  test('فشل تغيير كلمة المرور يعيد الحالة المحملة', () async {
    final (bloc, repo) = await _createBloc();
    repo.result = ApiResult.failure(
      errorInfo: const ErrorInfo(message: 'كلمة المرور القديمة خاطئة'),
    );

    bloc.add(ResetPassEvent.dataChanged(resetPassEntity: _entity()));
    await pumpEventQueue();
    bloc.add(const ResetPassEvent.resetPass());
    await pumpEventQueue();

    expect(repo.calls, 1);
    expect(
      bloc.state.maybeMap(loaded: (_) => true, orElse: () => false),
      isTrue,
    );
  });
}
