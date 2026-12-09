import 'package:alzefr_dash/features/site_content/domain/fields/site_content_fields.dart';
import 'package:alzefr_dash/features/site_content/domain/whatsapp_template_placeholders.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('كل قالب افتراضي يستخدم متغيّرات معروفة فقط', () {
    for (final field in SiteContentFields.all) {
      expect(
        unknownTemplatePlaceholders(field.key, field.fallback),
        isEmpty,
        reason: '${field.key} → ${field.fallback}',
      );
    }
  });

  test('يكتشف المتغيّر غير المعروف', () {
    expect(
      unknownTemplatePlaceholders(
        'settlement_whatsapp_message',
        'الخدمة: {name} — {foo}',
      ),
      {'foo'},
    );
  });

  test('يقبل المتغيّرات المعروفة', () {
    expect(
      unknownTemplatePlaceholders(
        'cart_whatsapp_totals',
        'الإجمالي: {grandTotal} ج.م',
      ),
      isEmpty,
    );
  });

  test('يتجاهل المفاتيح غير الموصوفة كقوالب', () {
    expect(
      unknownTemplatePlaceholders('whatsapp_number', '{anything}'),
      isEmpty,
    );
  });
}
