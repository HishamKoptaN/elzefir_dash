import 'dart:async';

import 'package:alzefr_dash/features/services/domain/service_entity.dart';
import 'package:alzefr_dash/features/services/domain/services_repo.dart';
import 'package:alzefr_dash/features/services/present/blocs/services_cubit.dart';
import 'package:alzefr_dash/features/services/present/blocs/services_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeServicesRepo implements ServicesRepo {
  final controller = StreamController<List<ServiceEntity>>.broadcast();
  final saved = <ServiceEntity>[];
  final deleted = <String>[];
  List<ServiceEntity>? reordered;

  @override
  Stream<List<ServiceEntity>> watch() => controller.stream;

  @override
  Future<void> save(ServiceEntity service) async => saved.add(service);

  @override
  Future<void> delete(String id) async => deleted.add(id);

  @override
  Future<void> reorder(List<ServiceEntity> services) async {
    reordered = services;
  }
}

ServiceEntity _service(String id, int order, {bool available = true}) {
  return ServiceEntity(
    id: id,
    name: id,
    title: '',
    description: '',
    price: 10,
    priceUnit: 'ج.م',
    image: '',
    available: available,
    order: order,
    type: 't',
  );
}

void main() {
  late _FakeServicesRepo repo;
  late ServicesCubit cubit;

  setUp(() {
    repo = _FakeServicesRepo();
    cubit = ServicesCubit(repo);
  });

  tearDown(() async {
    await repo.controller.close();
    await cubit.close();
  });

  test('init يستمع للخدمات ويعرضها', () async {
    await cubit.init();
    repo.controller.add([_service('a', 0), _service('b', 1)]);
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.status, ServicesStatus.loaded);
    expect(cubit.state.services.map((s) => s.id), ['a', 'b']);
  });

  test('save و delete يمران إلى المستودع', () async {
    await cubit.save(_service('a', 0));
    await cubit.delete('a');

    expect(repo.saved.single.id, 'a');
    expect(repo.deleted.single, 'a');
  });

  test('move يعيد ترتيب القائمة ويحفظها', () async {
    await cubit.init();
    repo.controller.add([_service('a', 0), _service('b', 1), _service('c', 2)]);
    await Future<void>.delayed(Duration.zero);

    await cubit.move('b', -1);

    expect(repo.reordered!.map((s) => s.id), ['b', 'a', 'c']);
  });

  test('setAvailable يحفظ نسخة غير متاحة', () async {
    await cubit.init();
    repo.controller.add([_service('a', 0)]);
    await Future<void>.delayed(Duration.zero);

    await cubit.setAvailable('a', false);

    expect(repo.saved.single.id, 'a');
    expect(repo.saved.single.available, isFalse);
  });
}
