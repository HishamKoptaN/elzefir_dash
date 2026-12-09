import '../../domain/service_entity.dart';

enum ServicesStatus { loading, loaded, failure }

class ServicesState {
  const ServicesState({
    required this.services,
    required this.status,
    this.error,
    this.saving = false,
  });

  const ServicesState.initial()
    : services = const [],
      status = ServicesStatus.loading,
      error = null,
      saving = false;

  final List<ServiceEntity> services;
  final ServicesStatus status;
  final Object? error;
  final bool saving;

  ServicesState copyWith({
    List<ServiceEntity>? services,
    ServicesStatus? status,
    Object? error,
    bool? saving,
  }) {
    return ServicesState(
      services: services ?? this.services,
      status: status ?? this.status,
      error: error,
      saving: saving ?? this.saving,
    );
  }
}
