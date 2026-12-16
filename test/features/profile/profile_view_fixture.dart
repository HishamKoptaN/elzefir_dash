import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/di/dio/api_module.dart';
import 'package:alzefr_dash/core/services/pusher_service.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/profile/domain/entities/presigned_url_entity.dart';
import 'package:alzefr_dash/features/profile/domain/entities/profile_entity.dart';
import 'package:alzefr_dash/features/profile/domain/entities/update_profile_req_entity.dart';
import 'package:alzefr_dash/features/profile/domain/repo/profile_repo.dart';
import 'package:alzefr_dash/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:alzefr_dash/features/profile/present/bloc/profile_bloc.dart';
import 'package:alzefr_dash/features/profile/present/views/profile_view.dart';
import 'package:event_bus/event_bus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

import '../../dashboard/dashboard_test_app.dart';

class FakeProfileRepo implements ProfileRepo {
  ApiResult<ProfileEntity> result = ApiResult.success(data: ProfileEntity());
  int calls = 0;

  @override
  Future<ApiResult<ProfileEntity>> getProfile() async {
    calls++;
    return result;
  }

  @override
  Future<ApiResult<PresignedUrlEntity>> presignedAvatarUrl({
    required String extension,
  }) async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<ProfileEntity>> updateProfile({
    required UpdateProfileReqEntity updateProfileReqEntity,
  }) async => const ApiResult.success(data: null);
}

/// ملف شخصي محمّل يعرض الاسم واسم المستخدم في البطاقة.
ProfileEntity sampleProfile() {
  return ProfileEntity(
    name: GenericFormInput.dirty(value: 'أحمد محمد'),
    username: UsernameFormInput.dirty('ahmed'),
  );
}

/// يهيّئ شاشة الملف الشخصي ببلوك حقيقي ومستودع وهمي.
Future<FakeProfileRepo> pumpProfileView(
  WidgetTester tester, {
  ApiResult<ProfileEntity>? result,
}) async {
  await getIt.reset();
  final repo = FakeProfileRepo()
    ..result = result ?? ApiResult.success(data: sampleProfile());
  final bloc = ProfileBloc(ProfileUseCases(repo));
  getIt.registerSingleton<ProfileBloc>(bloc);
  getIt.registerSingleton<PusherService>(
    PusherService(TokenStorage(), EventBus()),
  );
  addTearDown(() async {
    await bloc.close();
    await getIt.reset();
  });
  await pumpDashboard(
    tester,
    const ProfileView(),
    size: const Size(1440, 1600),
  );
  return repo;
}
