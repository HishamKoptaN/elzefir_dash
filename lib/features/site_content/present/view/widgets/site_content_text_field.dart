import 'package:flutter/material.dart';

import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/custom_text_form_field.dart';
import '../../../../../core/widgets/forms/labeled_field.dart';
import '../../../domain/site_content_field.dart';
import '../../../domain/whatsapp_template_placeholders.dart';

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
        ],
      ),
    );
  }
}
