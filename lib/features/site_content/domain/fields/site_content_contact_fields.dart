import '../site_content_field.dart';

/// بيانات التواصل وروابطها كما تظهر في التذييل وأزرار الاتصال السريع.
class SiteContactFields {
  static const fields = [
    SiteContentField(
      key: 'contact_title',
      label: 'عنوان قسم التواصل',
      fallback: 'تواصل معنا',
    ),
    SiteContentField(
      key: 'phone_label',
      label: 'رقم الهاتف الظاهر',
      fallback: '01008673836',
    ),
    SiteContentField(
      key: 'phone_url',
      label: 'رابط الاتصال',
      fallback: 'tel:01008673836',
    ),
    SiteContentField(
      key: 'whatsapp_number',
      label: 'رقم واتساب (بدون +)',
      fallback: '201124497981',
    ),
    SiteContentField(
      key: 'whatsapp_label',
      label: 'رقم واتساب الظاهر',
      fallback: '01124497981',
    ),
    SiteContentField(
      key: 'whatsapp_url',
      label: 'رابط واتساب',
      fallback: 'https://wa.me/201124497981',
    ),
    SiteContentField(
      key: 'address_label',
      label: 'العنوان الظاهر',
      fallback: 'العياط غرب - شارع الجيش - أمام سلم السكة الحديد بجوار صيدلية -د. لويز',
      multiline: true,
    ),
    SiteContentField(
      key: 'maps_url',
      label: 'رابط الخريطة',
      fallback: 'https://maps.google.com/?q=العياط+شارع+الجيش',
    ),
    SiteContentField(
      key: 'facebook_url',
      label: 'رابط فيسبوك',
      fallback: 'https://www.facebook.com/ELZEFIR',
    ),
    SiteContentField(
      key: 'instagram_url',
      label: 'رابط إنستغرام',
      fallback: 'https://www.instagram.com/elzefir_fish',
    ),
    SiteContentField(
      key: 'offer_whatsapp_message',
      label: 'نص واتساب لعرض اليوم',
      fallback: 'مرحباً، أريد طلب {offer_title}',
      multiline: true,
    ),
    SiteContentField(
      key: 'cart_whatsapp_header',
      label: 'نص واتساب - عنوان الطلب',
      fallback: 'طلب من مطعم أسماك الزفر:',
    ),
    SiteContentField(
      key: 'dish_order_whatsapp_message',
      label: 'نص واتساب - طلب الطبق',
      fallback: 'طلب طبق من مطعم أسماك الزفر:\n'
          'الطبق: {product_name}\n'
          'الكمية: {quantity}\n'
          'الوزن: {weight} كجم\n'
          'طريقة الطهي: {cooking_method}\n'
          'درجة التسوية: {doneness}\n'
          'مستوى الشطة: {spice}\n'
          'الإضافات: {addons}\n'
          'الإجمالي: {total} ج.م',
      multiline: true,
    ),
    SiteContentField(
      key: 'cart_whatsapp_item_count',
      label: 'نص واتساب - عدد الأصناف',
      fallback: 'عدد الأصناف: {count}',
    ),
    SiteContentField(
      key: 'cart_whatsapp_item',
      label: 'نص واتساب - سطر الصنف',
      fallback: '{quantity}× {name}{price_suffix}',
    ),
    SiteContentField(
      key: 'cart_whatsapp_item_total',
      label: 'نص واتساب - إجمالي الصنف',
      fallback: 'إجمالي الصنف: {unitTotal} ج.م',
    ),
    SiteContentField(
      key: 'cart_whatsapp_totals',
      label: 'نص واتساب - إجمالي الطلب',
      fallback: 'الإجمالي: {orderTotal} ج.م',
    ),
    SiteContentField(
      key: 'cart_whatsapp_item_price',
      label: 'نص واتساب - السعر مع الصنف',
      fallback: ' — {price}',
    ),
    SiteContentField(
      key: 'cart_whatsapp_requested_pickup',
      label: 'نص واتساب - موعد الاستلام',
      fallback: 'الموعد المطلوب للاستلام: {datetime}',
    ),
    SiteContentField(
      key: 'cart_whatsapp_price_note',
      label: 'نص واتساب - تنبيه السعر',
      fallback: 'السعر تقديري، يرجى تأكيد السعر وساعات العمل قبل التجهيز.',
      multiline: true,
    ),
  ];
}
