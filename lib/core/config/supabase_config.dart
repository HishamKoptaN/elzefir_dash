/// إعدادات Supabase في الداشبورد.
///
/// تُمرَّر عبر `--dart-define` (أو ملف إعداد محلي وقت التشغيل) ولا تُحفظ في
/// المستودع. `anon key` مفتاح عميل مسموح به، أما `service_role` فممنوع تماماً
/// داخل التطبيق.
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment('SUPABASE_URL');
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  /// هل تتوفر مفاتيح صالحة؟ الواجهة تعمل بدونها حتى يُجهَّز المشروع.
  static bool get isConfigured =>
      url.trim().isNotEmpty && anonKey.trim().isNotEmpty;
}
