import 'package:alzefr_dash/core/bootstrap/supabase_bootstrap.dart';
import 'package:alzefr_dash/core/config/supabase_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('غير مهيأ افتراضياً بدون مفاتيح', () {
    expect(SupabaseConfig.url, isEmpty);
    expect(SupabaseConfig.anonKey, isEmpty);
    expect(SupabaseConfig.isConfigured, isFalse);
  });

  test('التهيئة تتخطى بأمان عند غياب المفاتيح', () async {
    await initSupabaseIfConfigured();

    expect(supabaseClient, isNull);
  });
}
