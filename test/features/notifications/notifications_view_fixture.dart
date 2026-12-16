import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:alzefr_dash/features/notifications/domain/repo/notifications_repo.dart';
import 'package:alzefr_dash/features/notifications/domain/usecases/notifications_use_cases.dart';
import 'package:alzefr_dash/features/notifications/present/bloc/notifications_bloc.dart';
import 'package:alzefr_dash/features/notifications/present/view/notifications_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

/// مستودع إشعارات ببث محدود: ينتهي بعد آخر دفعة حتى لا يعلّق اشتراك الـ bloc.
class FakeNotificationsRepo implements NotificationsRepo {
  FakeNotificationsRepo(this.emissions);

  final List<List<NotificationEntity>> emissions;
  final markedRead = <String>[];
  var markAllCalls = 0;

  @override
  Stream<List<NotificationEntity>> watch() => Stream.fromIterable(emissions);

  @override
  Future<void> saveNotification({
    required NotificationEntity notification,
  }) async {}

  @override
  Future<ApiResult<void>> getNotifications() async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> markAsRead({required String id}) async {
    markedRead.add(id);
    return const ApiResult.success(data: null);
  }

  @override
  Future<ApiResult<void>> markAllAsRead() async {
    markAllCalls++;
    return const ApiResult.success(data: null);
  }
}

Future<FakeNotificationsRepo> pumpNotifications(
  WidgetTester tester,
  List<List<NotificationEntity>> emissions,
) async {
  final repo = FakeNotificationsRepo(emissions);
  final bloc = NotificationsBloc(NotificationsUseCases(repo));
  addTearDown(bloc.close);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => MaterialApp(
        home: Scaffold(body: NotificationsBody(bloc: bloc)),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
  return repo;
}
