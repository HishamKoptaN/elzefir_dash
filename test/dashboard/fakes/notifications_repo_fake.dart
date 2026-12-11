import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:alzefr_dash/features/notifications/domain/repo/notifications_repo.dart';

class FakeNotificationsRepo implements NotificationsRepo {
  FakeNotificationsRepo(this.emissions);

  final List<List<NotificationEntity>> emissions;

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
  Future<ApiResult<void>> markAsRead({required String id}) async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> markAllAsRead() async =>
      const ApiResult.success(data: null);
}
