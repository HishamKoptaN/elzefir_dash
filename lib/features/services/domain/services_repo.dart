import 'service_entity.dart';

abstract class ServicesRepo {
  Stream<List<ServiceEntity>> watch();

  Future<void> save(ServiceEntity service);

  Future<void> delete(String id);

  Future<void> reorder(List<ServiceEntity> services);
}
