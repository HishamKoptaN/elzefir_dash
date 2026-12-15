import 'package:alzefr_dash/features/site_content/domain/whatsapp_template_placeholders.dart';
import 'package:alzefr_dash/features/site_content/domain/whatsapp_template_preview.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('كل قالب واتساب له قيم معاينة تغطي متغيّراته المعروفة', () {
    for (final entry in whatsappTemplatePlaceholders.entries) {
      final samples = whatsappTemplatePreviewValues[entry.key];
      expect(samples, isNotNull, reason: entry.key);
      expect(samples!.keys.toSet(), entry.value, reason: entry.key);
    }
  });

  test('معاينة قالب طلب الطبق تستبدل كل المتغيّرات', () {
    final preview = renderWhatsAppTemplatePreview(
      'dish_order_whatsapp_message',
      'طلب طبق:\nالطبق: {product_name}\nالإجمالي: {total} ج.م',
    );

    expect(preview, contains('الطبق: سمك بوري بلدي'));
    expect(preview, contains('الإجمالي: 260 ج.م'));
    expect(preview, isNot(contains('{')));
  });

  test('المتغيّر غير المعروف يبقى كما هو في المعاينة', () {
    final preview = renderWhatsAppTemplatePreview(
      'cart_whatsapp_totals',
      'الإجمالي: {foo}',
    );

    expect(preview, 'الإجمالي: {foo}');
  });
}
