import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';
import 'package:alzefr_dash/features/products/present/view/widgets/form/product_weights_presets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

void main() {
  group('ProductUpsertReqEntity availableWeights', () {
    test('isEdited detects availableWeights change', () {
      const original = ProductUpsertReqEntity(
        id: 1,
        name: GenericFormInput.dirty(value: 'سمك بوري'),
        availableWeights: [0.5, 1.0],
      );
      final edited = original.copyWith(availableWeights: const [1.0]);

      expect(edited.isEdited(original: original), isTrue);
    });

    test('isEdited ignores same availableWeights', () {
      const original = ProductUpsertReqEntity(
        id: 1,
        availableWeights: [0.5, 1.0],
      );
      final same = original.copyWith(availableWeights: const [0.5, 1.0]);

      expect(same.isEdited(original: original), isFalse);
    });

    test('keeps product-specific weights on copyWith', () {
      const req = ProductUpsertReqEntity(availableWeights: [0.25, 0.5, 1.0]);

      final next = req.copyWith(availableWeights: const [0.75, 1.5]);

      expect(next.availableWeights, [0.75, 1.5]);
    });
  });

  group('parseOrderWeights', () {
    test('parses label|weight lines', () {
      final items = parseOrderWeights('ربع كيلو | 0.25\nكيلو | 1');

      expect(items.map((e) => e.$1), [0.25, 1.0]);
      expect(items.map((e) => e.$2), ['ربع كيلو', 'كيلو']);
    });

    test('falls back to defaults on empty input', () {
      expect(parseOrderWeights(''), defaultOrderWeights);
    });

    test('skips invalid and duplicate weights', () {
      final items = parseOrderWeights('نص | abc\nنصف | 0.5\nنص | 0.5');

      expect(items.map((e) => e.$1), [0.5]);
    });
  });
}
