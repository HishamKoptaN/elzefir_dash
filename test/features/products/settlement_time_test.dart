import 'package:alzefr_dash/features/products/data/mapper/products_mapper.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_entity.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('settlementTime', () {
    test('المنتج القديم يحصل على صفر', () {
      expect(const ProductEntity().settlementTime, 0);
    });

    test('يُحوّل إلى رقم عند حفظ النموذج', () {
      final req = ProductUpsertReqEntity(
        price: GenericFormInput.dirty(value: '120'),
        settlementTime: GenericFormInput.dirty(value: '25'),
      );

      expect(req.toModel().settlementTime, 25);
    });

    test('تغيير المدة وحده يفعّل زر الحفظ', () {
      final original = ProductUpsertReqEntity(
        price: GenericFormInput.dirty(value: '120'),
        settlementTime: const GenericFormInput.pure(),
      );
      final edited = original.copyWith(
        settlementTime: GenericFormInput.dirty(value: '25'),
      );

      expect(edited.isEdited(original: original), isTrue);
    });

    test('الفراغ يعني صفراً والقيم الصحيحة تُقرأ', () {
      expect(ProductUpsertReqEntity.tryParseSettlementTime(null), 0);
      expect(ProductUpsertReqEntity.tryParseSettlementTime(''), 0);
      expect(ProductUpsertReqEntity.tryParseSettlementTime('  '), 0);
      expect(ProductUpsertReqEntity.tryParseSettlementTime('0'), 0);
      expect(ProductUpsertReqEntity.tryParseSettlementTime('25'), 25);
    });

    test('يرفض القيم غير الصحيحة والأرقام الأكبر من int', () {
      for (final value in ['-1', '1.5', 'abc', '٢٥', '999999999999999999999999']) {
        expect(ProductUpsertReqEntity.tryParseSettlementTime(value), isNull);
      }
    });
  });
}
