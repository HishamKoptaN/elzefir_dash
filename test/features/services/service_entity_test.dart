import 'package:alzefr_dash/features/services/domain/service_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ServiceEntity', () {
    test('fromFirestore parses fields with safe fallbacks', () {
      final service = ServiceEntity.fromFirestore('s1', {
        'name': 'تنظيف',
        'title': 'تنظيف شامل',
        'description': 'وصف',
        'price': 25.5,
        'priceUnit': 'ريال',
        'image': 'https://img',
        'available': false,
        'order': 3,
        'type': 'cleaning',
      });

      expect(service.id, 's1');
      expect(service.name, 'تنظيف');
      expect(service.price, 25.5);
      expect(service.available, isFalse);
      expect(service.order, 3);
      expect(service.type, 'cleaning');
    });

    test('fromFirestore handles missing/invalid values', () {
      final service = ServiceEntity.fromFirestore('s2', {
        'price': 'oops',
        'available': null,
        'order': 'x',
      });

      expect(service.id, 's2');
      expect(service.name, '');
      expect(service.price, 0);
      expect(service.available, isTrue);
      expect(service.order, 0);
    });

    test('toFirestore round trips key fields', () {
      const service = ServiceEntity(
        id: 's3',
        name: 'نقل',
        title: 't',
        description: 'd',
        price: 10,
        priceUnit: 'ر.س',
        image: 'img',
        available: true,
        order: 1,
        type: 'move',
      );

      final map = service.toFirestore();
      expect(map['id'], 's3');
      expect(map['name'], 'نقل');
      expect(map['price'], 10);
      expect(map['available'], isTrue);
      expect(map['order'], 1);
    });
  });
}
