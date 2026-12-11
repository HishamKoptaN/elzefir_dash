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

  static const presets = <(double, String)>[
    (0.125, 'ثمن كيلو'),
    (0.5, 'نص كيلو'),
    (1, 'كيلو'),
    (2, 'اتنين كيلو'),
  ];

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
    final selected = req.availableWeights;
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
                selected: selected.any(
                  (value) => (value - weight).abs() < 0.001,
                ),
                onSelected: (_) => _toggle(weight),
              ),
          ],
        ),
      ],
    );
  }
}
