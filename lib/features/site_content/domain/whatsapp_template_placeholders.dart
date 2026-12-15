/// المتغيّرات التي يفهمها كل قالب واتساب قابل للتحرير في `settings/general`.
///
/// أي `{placeholder}` خارج هذه المجموعة يصل للعميل كنص خام، لذلك يمنعه
/// الداشبورد قبل الحفظ.
const Map<String, Set<String>> whatsappTemplatePlaceholders = {
  'hero_order_whatsapp_message': {},
  'product_order_whatsapp_message': {'product', 'quantity'},
  'dish_order_whatsapp_message': {
    'product_name',
    'quantity',
    'weight',
    'cooking_method',
    'doneness',
    'spice',
    'addons',
    'total',
  },
  'offer_whatsapp_message': {'offer_title'},
  'settlement_whatsapp_message': {
    'name',
    'description',
    'price',
    'priceUnit',
    'type',
  },
  'cart_whatsapp_header': {},
  'cart_whatsapp_item_count': {'count'},
  'cart_whatsapp_item': {
    'quantity',
    'name',
    'price_suffix',
    'unit_price',
    'unitPrice',
    'unit_total',
    'unitTotal',
  },
  'cart_whatsapp_item_price': {'price'},
  'cart_whatsapp_item_total': {'unit_total', 'unitTotal'},
  'cart_whatsapp_totals': {
    'order_total',
    'orderTotal',
    'grand_total',
    'grandTotal',
  },
  'cart_whatsapp_requested_pickup': {'datetime'},
  'cart_whatsapp_price_note': {},
};

final _placeholderPattern = RegExp(r'\{([^{}]+)\}');

/// أسماء المتغيّرات المكتوبة في [template] ولا يعرفها القالب [key].
Set<String> unknownTemplatePlaceholders(String key, String template) {
  final allowed = whatsappTemplatePlaceholders[key];
  if (allowed == null) return const {};
  final found = _placeholderPattern
      .allMatches(template)
      .map((match) => match.group(1)!.trim())
      .toSet();
  return found.difference(allowed);
}
