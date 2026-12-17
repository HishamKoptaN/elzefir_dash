import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/custom_text_form_field.dart';
import '../../../../../core/widgets/forms/form_section_card.dart';
import '../../controller/site_content_controller.dart';

/// أوزان وكميات الطلب عبر واتساب. السطر: `العنوان | الوزن بالكيلو`.
class WhatsAppOrderQuantitiesEditor extends StatelessWidget {
  const WhatsAppOrderQuantitiesEditor({super.key, required this.controller});

  static const settingKey = 'whatsapp_order_quantities';
  static const fishAverageWeightKey = 'fish_average_weight_kg';
  static const defaultLines =
      'ثمن كيلو | 0.125\nنص كيلو | 0.5\nكيلو | 1\n'
      'كيلو ونص | 1.5\nاتنين كيلو | 2\nاتنين كيلو ونص | 2.5';

  final SiteContentController controller;

  @override
  Widget build(BuildContext context) {
    return FormSectionCard(
      icon: Icons.scale_outlined,
      tint: context.colorScheme.primary,
      title: 'كميات الطلب عبر واتساب',
      subtitle: 'اتركها فارغة لاستخدام الكميات الافتراضية',
      children: [
        CustomTextFormField(
          width: .infinity,
          initialValue: controller.valueOf(settingKey),
          maxLines: 5,
          onChanged: (value) => controller.setValue(settingKey, value),
        ),
        Text(
          'السطر: العنوان | الوزن بالكيلو\n$defaultLines',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        CustomTextFormField(
          width: .infinity,
          initialValue: controller.valueOf(fishAverageWeightKey),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'متوسط وزن السمكة الواحدة بالكيلو',
            hintText: '0.5',
          ),
          onChanged: (value) =>
              controller.setValue(fishAverageWeightKey, value),
        ),
      ],
    );
  }
}
