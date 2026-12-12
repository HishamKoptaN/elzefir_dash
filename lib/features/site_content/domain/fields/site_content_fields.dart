import 'site_content_about_fields.dart';
import 'site_content_contact_fields.dart';
import '../site_content_field.dart';
import 'site_content_info_fields.dart';

/// حقول نصوص الصفحة الرئيسية التي يملك المشرف تعديلها.
class SiteContentFields {
  static const hero = [
    SiteContentField(
      key: 'hero_eyebrow_brand',
      label: 'اسم المطعم في الواجهة',
      fallback: 'مطعم أسماك الزفر',
    ),
    SiteContentField(
      key: 'hero_eyebrow_tagline',
      label: 'عبارة الواجهة العلوية',
      fallback: 'جودة عالية بأسعار اقتصادية',
    ),
    SiteContentField(
      key: 'hero_headline_1',
      label: 'عنوان الواجهة - السطر الأول',
      fallback: 'جودة عالية',
    ),
    SiteContentField(
      key: 'hero_headline_2',
      label: 'عنوان الواجهة - السطر الثاني',
      fallback: 'بأسعار اقتصادية',
    ),
    SiteContentField(
      key: 'hero_cta_order',
      label: 'نص زر الطلب',
      fallback: 'اطلب الآن',
    ),
    SiteContentField(
      key: 'hero_order_whatsapp_message',
      label: 'نص واتساب من زر الطلب',
      fallback: 'مرحباً، أريد طلب من مطعم أسماك الزفر',
      multiline: true,
    ),
    SiteContentField(
      key: 'hero_cta_explore',
      label: 'نص زر استكشاف القائمة',
      fallback: 'استكشف القائمة',
    ),
  ];

  static const sections = [
    SiteContentField(
      key: 'featured_title',
      label: 'عنوان قسم الأطباق',
      fallback: 'أطباق مميزة والأكثر طلباً',
    ),
    SiteContentField(
      key: 'featured_subtitle',
      label: 'وصف قسم الأطباق',
      fallback: 'تحضير طازج على أصوله بالخلطات السرية',
    ),
    SiteContentField(
      key: 'chef_badge',
      label: 'شارة اختيارات الشيف',
      fallback: 'اختيارات الشيف',
    ),
    SiteContentField(
      key: 'prices_title',
      label: 'عنوان المنيو المختصر',
      fallback: 'منيو اليوم المختصر وأسعاره',
    ),
    SiteContentField(
      key: 'product_order_whatsapp_message',
      label: 'نص واتساب لطلب المنتج',
      fallback:
          'طلب منتج من مطعم أسماك الزفر:\n'
          'المنتج: {product}\n'
          'الكمية: {quantity}\n'
          '\n'
          'ايه تقييمك؟\n'
          'وهل عندك اقتراحات؟',
      multiline: true,
    ),
    SiteContentField(
      key: 'settlement_title',
      label: 'عنوان قسم تسوية السمك الخارجي',
      fallback: 'تسوية السمك الخارجي',
    ),
    SiteContentField(
      key: 'settlement_price_note',
      label: 'توضيح سعر قسم التسوية',
      fallback: 'السعر للكيلو',
    ),
    SiteContentField(
      key: 'settlement_whatsapp_message',
      label: 'نص واتساب لخدمات التسوية',
      fallback:
          'طلب خدمة تسوية السمك الخارجي من مطعم أسماك الزفر\n'
          'الخدمة: {name}\n'
          'الوصف: {description}\n'
          'السعر: {price} ج.م {priceUnit}\n'
          'النوع: {type}',
      multiline: true,
    ),
    SiteContentField(
      key: 'predict_and_win_enabled',
      label: 'إظهار مسابقة توقع واكسب',
      fallback: 'false',
    ),
    SiteContentField(
      key: 'predict_and_win_title',
      label: 'عنوان مسابقة توقع واكسب',
      fallback: 'توقع واكسب',
    ),
    SiteContentField(
      key: 'predict_and_win_description',
      label: 'وصف المسابقة',
      fallback: 'توقع نتائج المباريات وادخل السحب على الجائزة.',
      multiline: true,
    ),
    SiteContentField(
      key: 'predict_and_win_prize',
      label: 'الجائزة',
      fallback: 'وجبة سمك مشوي لشخصين',
    ),
    SiteContentField(
      key: 'predict_and_win_matches_json',
      label: 'المباريات (JSON)',
      fallback: '[]',
      multiline: true,
    ),
  ];

  static const all = [
    ...hero,
    ...sections,
    ...SiteAboutFields.fields,
    ...SiteContactFields.fields,
    ...SiteInfoFields.fields,
  ];
}
