import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';

bool _ready = false;

/// يهيّئ Supabase فقط عند توفر المفاتيح، حتى تعمل الواجهة بدونها.
Future<void> initSupabaseIfConfigured() async {
  if (_ready || !SupabaseConfig.isConfigured) return;
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );
  _ready = true;
}

/// العميل بعد التهيئة، أو `null` إن لم تُضبط المفاتيح بعد.
SupabaseClient? get supabaseClient => _ready ? Supabase.instance.client : null;
