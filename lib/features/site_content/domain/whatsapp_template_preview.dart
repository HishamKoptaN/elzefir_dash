/// قيم تجريبية لمعاينة قوالب واتساب قبل الحفظ، لكل مفتاح سعرتها
/// [whatsappTemplatePlaceholders] تغطي متغيّراته المعروفة نفسها.
const Map<String, Map<String, String>> whatsappTemplatePreviewValues = {
  'hero_order_whatsapp_message': {},
  'product_order_whatsapp_message': {
    'product': 'سمك بوري بلدي',
    'quantity': 'كيلو',
  },
  'dish_order_whatsapp_message': {
    'product_name': 'سمك بوري بلدي',
    'quantity': 'كيلو',
    'weight': '1.5',
    'cooking_method': 'مشوي بالزيت والليمون',
    'doneness': 'مظبوطة طرية',
    'spice': 'شطة خفيفة',
    'addons': 'أرز صيادية، طحينة',
    'total': '260',
  },
  'offer_whatsapp_message': {'offer_title': 'بلطي سوبر اليوم'},
  'settlement_whatsapp_message': {
    'name': 'تسوية خارجية مشوي',
    'description': 'تنظيف وتجهيز سمك خارجي',
    'price': '50',
    'priceUnit': 'للكيلو',
    'type': 'مشوي',
  },
  'cart_whatsapp_header': {},
  'cart_whatsapp_item_count': {'count': '3'},
  'cart_whatsapp_item': {
    'quantity': '2',
    'name': 'بلطي بلدي',
    'price_suffix': ' — 150',
    'unit_price': '150',
    'unitPrice': '150',
    'unit_total': '300',
    'unitTotal': '300',
  },
  'cart_whatsapp_item_price': {'price': '150'},
  'cart_whatsapp_item_total': {'unit_total': '300', 'unitTotal': '300'},
  'cart_whatsapp_totals': {
    'order_total': '540',
    'orderTotal': '540',
    'grand_total': '540',
    'grandTotal': '540',
  },
  'cart_whatsapp_requested_pickup': {'datetime': 'السبت ٧:٠٠ مساءً'},
  'cart_whatsapp_price_note': {},
};

/// يعرض معاينة للقالب [template] الخاص بالمفتاح [key] بقيم تجريبية.
String renderWhatsAppTemplatePreview(String key, String template) {
  final values = whatsappTemplatePreviewValues[key];
  if (values == null) {
    return template;
  }
  var result = template;
  for (final entry in values.entries) {
    result = result.replaceAll('{${entry.key}}', entry.value);
  }
  return result;
}
