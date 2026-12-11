import 'dart:convert';

/// صياغة وقراءة مباريات مسابقة «توقع واكسب».
class PredictAndWinMatches {
  PredictAndWinMatches._();

  static const keys = ['id', 'team1', 'team2', 'date'];

  static String toText(List<Map<String, String>> matches) {
    return matches
        .map((match) => keys.map((key) => match[key] ?? '').join(' | '))
        .join('\n');
  }

  static List<Map<String, String>> parse(String text) {
    return [
      for (final line in text.split('\n'))
        if (line.trim().isNotEmpty)
          () {
            final parts = line.split('|');
            return {
              for (final (index, key) in keys.indexed)
                key: index < parts.length ? parts[index].trim() : '',
            };
          }(),
    ];
  }

  /// يحوّل نص المشرف إلى JSON محفوظ في `settings/general`.
  static String encode(String text) {
    return jsonEncode(parse(text));
  }

  static List<Map<String, String>> decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final item in decoded)
          if (item is Map<String, dynamic>)
            {for (final key in keys) key: item[key]?.toString() ?? ''},
      ];
    } catch (_) {
      return const [];
    }
  }
}
