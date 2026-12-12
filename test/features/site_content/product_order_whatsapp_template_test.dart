import 'package:alzefr_dash/features/site_content/domain/fields/site_content_fields.dart';
import 'package:alzefr_dash/features/site_content/domain/whatsapp_template_placeholders.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('product order message is editable with known placeholders', () {
    final field = SiteContentFields.all.firstWhere(
      (field) => field.key == 'product_order_whatsapp_message',
    );

    expect(field.multiline, isTrue);
    expect(unknownTemplatePlaceholders(field.key, field.fallback), isEmpty);
    expect(
      unknownTemplatePlaceholders(
        field.key,
        'مرحبا {product} الكمية {quantity}',
      ),
      isEmpty,
    );
    expect(unknownTemplatePlaceholders(field.key, '{unknown}'), {'unknown'});
  });
}
