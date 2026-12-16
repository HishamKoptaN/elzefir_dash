import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/utils/extensions/theme_ext.dart';
import 'package:alzefr_dash/core/widgets/forms/form_section_card.dart';
import 'package:alzefr_dash/features/products/domain/entities/product_upsert_req_entity.dart';

import '../../../blocs/product_upsert_bloc/product_upsert_bloc.dart';
import 'product_weights_presets.dart';

/// يحدد الأوزان التي يستطيع الزبون طلبها لهذا المنتج.
/// عدم اختيار أي وزن يعني إتاحة كل الأوزان المعتادة.
class ProductWeightsField extends StatelessWidget {
  const ProductWeightsField({super.key, required this.req});

  final ProductUpsertReqEntity req;

  /// نفس مفتاح إعدادات الموقع التي يقرأها التطبيق.
  static const settingKey = 'whatsapp_order_quantities';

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

  /// بث الإعدادات، أو null قبل تهيئة Firebase (كما في الاختبارات).
  Stream<DocumentSnapshot<Map<String, dynamic>>>? _settingsStream() {
    if (Firebase.apps.isEmpty) return null;
    return FirebaseFirestore.instance
        .collection('settings')
        .doc('general')
        .snapshots();
  }

  Widget _card(BuildContext context, List<(double, String)> presets) {
    return FormSectionCard(
      icon: Icons.scale_outlined,
      tint: context.colorScheme.secondary,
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
  }

  @override
  Widget build(BuildContext context) {
    final stream = _settingsStream();
    if (stream == null) return _card(context, defaultOrderWeights);
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: stream,
      builder: (context, snapshot) {
        final raw = snapshot.data?.data()?[settingKey];
        return _card(
          context,
          raw is String && raw.trim().isNotEmpty ? parseOrderWeights(raw) : defaultOrderWeights,
        );
      },
    );
  }
}
