import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/utils/extensions/theme_ext.dart';
import 'package:alzefr_dash/core/widgets/forms/form_section_card.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';

import '../../../blocs/product_upsert_bloc/product_upsert_bloc.dart';

/// يحدد الأوزان التي يستطيع الزبون طلبها لهذا المنتج.
/// عدم اختيار أي وزن يعني إتاحة كل الأوزان المعتادة.
class ProductWeightsField extends StatelessWidget {
  const ProductWeightsField({super.key, required this.req});

  final ProductUpsertReqEntity req;

  /// نفس مفتاح إعدادات الموقع التي يقرأها التطبيق.
  static const settingKey = 'whatsapp_order_quantities';

  static const defaults = <(double, String)>[
    (0.125, 'ثمن كيلو'),
    (0.5, 'نص كيلو'),
    (1, 'كيلو'),
    (2, 'اتنين كيلو'),
  ];

  /// يقرأ صيغة `العنوان | الوزن` سطراً سطراً، ويعيد الافتراضي عند غيابها.
  static List<(double, String)> parse(String raw) {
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
    return items.isEmpty ? defaults : items;
  }

  void _toggle(double weight) {
    final next = [...req.availableWeights];
    if (!next.remove(weight)) {
      next.add(weight);
    }
    next.sort();
    getIt<ProductUpsertBloc>().add(
      ProductUpsertEvent.dataChanged(
        productUpsertReq: req.copyWith(availableWeights: next),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('settings')
          .doc('general')
          .snapshots(),
      builder: (context, snapshot) {
        final raw = snapshot.data?.data()?[settingKey];
        final presets = raw is String && raw.trim().isNotEmpty
            ? parse(raw)
            : defaults;
        return FormSectionCard(
          icon: Icons.scale_outlined,
          tint: colors.secondary,
          title: 'الأوزان المتاحة للطلب',
          subtitle: 'بدون اختيار تظهر كل الأوزان؛ اختر ما يناسب هذا المنتج',
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (weight, label) in presets)
                  FilterChip(
                    label: Text(label),
                    selected: req.availableWeights.any(
                      (value) => (value - weight).abs() < 0.001,
                    ),
                    onSelected: (_) => _toggle(weight),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
