import 'package:alzefr_dash/features/site_content/domain/fields/site_content_fields.dart';
import 'package:alzefr_dash/features/site_content/domain/site_content_field.dart';
import 'package:alzefr_dash/features/site_content/present/controller/site_content_controller.dart';
import 'package:alzefr_dash/features/site_content/data/site_content_data_src.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('registers every editable automatic whatsapp template', () {
    final fields = <String, SiteContentField>{
      for (final field in SiteContentFields.all) field.key: field,
    };

    const keys = [
      'hero_order_whatsapp_message',
      'dish_order_whatsapp_message',
      'offer_whatsapp_message',
      'settlement_whatsapp_message',
      'cart_whatsapp_header',
      'cart_whatsapp_item_count',
      'cart_whatsapp_item',
      'cart_whatsapp_item_price',
      'cart_whatsapp_item_total',
      'cart_whatsapp_totals',
      'cart_whatsapp_requested_pickup',
      'cart_whatsapp_price_note',
    ];

    for (final key in keys) {
      expect(fields, contains(key));
    }
    expect(
      fields['offer_whatsapp_message']!.fallback,
      contains('{offer_title}'),
    );
    expect(fields['settlement_whatsapp_message']!.fallback, contains('{name}'));
    expect(
      fields['settlement_whatsapp_message']!.fallback,
      contains('{price}'),
    );
    expect(
      fields['settlement_whatsapp_message']!.fallback,
      contains('{priceUnit}'),
    );
    expect(fields['settlement_whatsapp_message']!.fallback, contains('{type}'));
    expect(fields['cart_whatsapp_item']!.fallback, contains('{price_suffix}'));
    expect(fields['cart_whatsapp_item_price']!.fallback, contains('{price}'));
    expect(
      fields['dish_order_whatsapp_message']!.fallback,
      contains('{product_name}'),
    );
    expect(
      fields['dish_order_whatsapp_message']!.fallback,
      contains('{total}'),
    );
  });

  test('site content controller can save whatsapp template fields', () async {
    final dataSrc = _FakeSiteContentDataSrc();
    final controller = SiteContentController(dataSrc: dataSrc);
    await controller.load();

    controller.setValue('hero_order_whatsapp_message', 'مرحباً، نص جديد');
    await controller.save();

    expect(dataSrc.saved['hero_order_whatsapp_message'], 'مرحباً، نص جديد');
    expect(dataSrc.saved, contains('settlement_whatsapp_message'));
    expect(dataSrc.saved, contains('cart_whatsapp_price_note'));
  });

  test(
    'controller refuses to save a template with unknown placeholders',
    () async {
      final dataSrc = _FakeSiteContentDataSrc();
      final controller = SiteContentController(dataSrc: dataSrc);
      await controller.load();

      controller.setValue('cart_whatsapp_totals', 'الإجمالي: {foo}');
      expect(controller.hasTemplateErrors, isTrue);
      expect(controller.canSave, isFalse);
      expect(await controller.save(), isFalse);
      expect(dataSrc.saved, isEmpty);

      controller.setValue('cart_whatsapp_totals', 'الإجمالي: {grandTotal}');
      expect(controller.hasTemplateErrors, isFalse);
      expect(controller.canSave, isTrue);
    },
  );
}

class _FakeSiteContentDataSrc implements SiteContentDataSrc {
  Map<String, dynamic> saved = {};

  @override
  Future<Map<String, dynamic>> get() async => {};

  @override
  Future<void> save(Map<String, dynamic> values) async {
    saved = Map<String, dynamic>.from(values);
  }

  @override
  Future<int> deletePredictions() async => 0;
}
