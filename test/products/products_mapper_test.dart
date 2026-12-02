import 'package:alzefr_dash/features/products/data/mapper/products_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizeProductJson converts legacy category id to an integer', () {
    final normalized = normalizeProductJson({
      'price': '١٢٠',
      'category_id': '4',
    });

    expect(normalized['price'], '120');
    expect(normalized['category_id'], 4);
    expect(normalized['category'], {'id': 4});
  });
}
