import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/custom_text_form_field.dart';
import '../../../../../core/widgets/forms/labeled_field.dart';
import '../../../domain/site_content_field.dart';
import '../../../domain/whatsapp_template_placeholders.dart';
import '../../../domain/whatsapp_template_preview.dart';

/// حقل نصي من وصف [SiteContentField] مع تحذير للمتغيّرات غير المعروفة في
/// قوالب واتساب.
class SiteContentTextField extends StatelessWidget {
  const SiteContentTextField({
    super.key,
    required this.field,
    required this.value,
    required this.onChanged,
  });

  final SiteContentField field;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final unknown = unknownTemplatePlaceholders(field.key, value);
    return LabeledField(
      label: field.label,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          CustomTextFormField(
            width: .infinity,
            initialValue: value,
            maxLines: field.multiline ? 3 : 1,
            onChanged: onChanged,
          ),
          if (unknown.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'متغيّرات غير معروفة: ${unknown.map((name) => '{$name}').join('، ')}',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            ),
          if (whatsappTemplatePlaceholders.containsKey(field.key))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Container(
                width: .infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerHighest,
                  borderRadius: .circular(8),
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'معاينة الرسالة',
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: .w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      renderWhatsAppTemplatePreview(field.key, value),
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
