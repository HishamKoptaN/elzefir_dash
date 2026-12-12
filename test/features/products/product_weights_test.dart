import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';
import 'package:alzefr_dash/features/products/present/view/widgets/form/product_weights_field.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('تغيير الأوزان المتاحة يعد تعديلاً', () {
    const original = ProductUpsertReqEntity(availableWeights: [0.5, 1]);
    final updated = original.copyWith(availableWeights: [0.5]);

    expect(updated.isEdited(original: original), isTrue);
    expect(original.isEdited(original: original), isFalse);
  });

  test('يفسر إعداد الأوزان ويتجاهل الأسطر غير الصالحة', () {
    expect(ProductWeightsField.parse('كيلو | 1\nنص | 0.5\nخطأ'), [
      (1.0, 'كيلو'),
      (0.5, 'نص'),
    ]);
    expect(ProductWeightsField.parse(''), ProductWeightsField.defaults);
  });
}
