import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/service_entity.dart';
import '../domain/services_repo.dart';

class FirestoreServicesRepo implements ServicesRepo {
  // الحقل خاص والوسيط العام يحمل اسماً مختلفاً، فلا يمكن استخدام initializing formal.
  // ignore: prefer_initializing_formals
  FirestoreServicesRepo({FirebaseFirestore? firestore}) : _firestore = firestore;

  final FirebaseFirestore? _firestore;

  FirebaseFirestore get firestore => _firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _services =>
      firestore.collection('services');

  @override
  Stream<List<ServiceEntity>> watch() {
    return _services.snapshots().map((snapshot) {
      final services = snapshot.docs
          .map((doc) => ServiceEntity.fromFirestore(doc.id, doc.data()))
          .toList();
      services.sort((a, b) => a.order.compareTo(b.order));
      return services;
    });
  }

  @override
  Future<void> save(ServiceEntity service) async {
    final reference = service.id.isEmpty
        ? _services.doc()
        : _services.doc(service.id);
    final value = service.id.isEmpty
        ? service.copyWith(id: reference.id)
        : service;
    await reference.set(value.toFirestore(), SetOptions(merge: true));
  }

  @override
  Future<void> delete(String id) async {
    await _services.doc(id).delete();
  }

  @override
  Future<void> reorder(List<ServiceEntity> services) async {
    final batch = firestore.batch();
    for (final (index, service) in services.indexed) {
      batch.set(_services.doc(service.id), {
        'order': index,
      }, SetOptions(merge: true));
    }
    await batch.commit();
  }
}
