import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/service_entity.dart';
import '../../domain/services_repo.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  ServicesCubit(this._repo) : super(const ServicesState.initial());

  final ServicesRepo _repo;
  StreamSubscription<List<ServiceEntity>>? _subscription;

  Future<void> init() async {
    await _subscription?.cancel();
    _subscription = _repo.watch().listen(
      (services) {
        emit(state.copyWith(services: services, status: ServicesStatus.loaded));
      },
      onError: (Object error) {
        emit(state.copyWith(status: ServicesStatus.failure, error: error));
      },
    );
  }

  Future<void> save(ServiceEntity service) async {
    emit(state.copyWith(saving: true));
    try {
      await _repo.save(service);
    } catch (error) {
      emit(state.copyWith(error: error));
      rethrow;
    } finally {
      emit(state.copyWith(saving: false));
    }
  }

  Future<void> delete(String id) async {
    await _repo.delete(id);
  }

  Future<void> move(String id, int delta) async {
    final services = [...state.services]
      ..sort((a, b) => a.order.compareTo(b.order));
    final index = services.indexWhere((service) => service.id == id);
    if (index < 0) return;
    final target = index + delta;
    if (target < 0 || target >= services.length) return;
    final item = services.removeAt(index);
    services.insert(target, item);
    await _repo.reorder(services);
  }

  Future<void> setAvailable(String id, bool value) async {
    final index = state.services.indexWhere((item) => item.id == id);
    if (index < 0) return;
    await _repo.save(state.services[index].copyWith(available: value));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
