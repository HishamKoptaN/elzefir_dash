/// الأوزان المعتادة للطلب عند غياب إعداد الموقع.
const defaultOrderWeights = <(double, String)>[
  (0.125, 'ثمن كيلو'),
  (0.5, 'نص كيلو'),
  (1, 'كيلو'),
  (2, 'اتنين كيلو'),
];

/// يقرأ إعداد `العنوان | الوزن` سطراً سطراً، ويعيد الافتراضي عند غيابه.
List<(double, String)> parseOrderWeights(String raw) {
  final items = <(double, String)>[];
  for (final line in raw.split('\n')) {
    final parts = line.split('|');
    if (parts.length < 2) continue;
    final label = parts[0].trim();
    final weight = double.tryParse(
      parts[1].trim().replaceAll('٫', '.').replaceAll(',', '.'),
    );
    if (label.isEmpty || weight == null || weight <= 0) continue;
    if (items.any((item) => (item.$1 - weight).abs() < 0.001)) continue;
    items.add((weight, label));
  }
  return items.isEmpty ? defaultOrderWeights : items;
}
