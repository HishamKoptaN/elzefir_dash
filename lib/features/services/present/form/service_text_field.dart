import 'package:material_ui/material_ui.dart';

class ServiceTextField extends StatelessWidget {
  const ServiceTextField(
    this.controller,
    this.label, {
    super.key,
    this.required = false,
    this.numeric = false,
    this.integer = false,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final bool required;
  final bool numeric;
  final bool integer;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: numeric
            ? TextInputType.numberWithOptions(decimal: !integer)
            : null,
        validator: (value) {
          final text = value?.trim() ?? '';
          if (required && text.isEmpty) return 'هذا الحقل مطلوب';
          if (numeric) {
            if (text.isEmpty) return 'هذا الحقل مطلوب';
            if (integer) {
              final parsed = int.tryParse(text);
              if (parsed == null || parsed < 0) return 'أدخل عدداً صحيحاً';
            } else {
              final parsed = num.tryParse(text);
              if (parsed == null || !parsed.isFinite || parsed < 0) {
                return 'أدخل رقماً صحيحاً';
              }
            }
          }
          return null;
        },
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
