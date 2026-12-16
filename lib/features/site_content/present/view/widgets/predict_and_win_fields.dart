import 'package:material_ui/material_ui.dart';

import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/custom_text_form_field.dart';
import '../../../../../core/widgets/forms/labeled_field.dart';
import '../../controller/site_content_controller.dart';
import 'predict_and_win_keys.dart';
import 'predict_and_win_matches.dart';

/// حقول مسابقة «توقع واكسب» داخل محرر نصوص الموقع.
class PredictAndWinFields extends StatelessWidget {
  const PredictAndWinFields({super.key, required this.controller});

  final SiteContentController controller;

  Widget _field({
    required String fieldKey,
    required String label,
    required String initial,
    required ValueChanged<String> onChanged,
    int maxLines = 1,
  }) {
    return LabeledField(
      label: label,
      child: CustomTextFormField(
        key: ValueKey('predict-$fieldKey'),
        width: .infinity,
        initialValue: initial,
        maxLines: maxLines,
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        _field(
          fieldKey: 'title',
          label: 'عنوان المسابقة',
          initial: controller.valueOf(PredictAndWinKeys.title),
          onChanged: (value) {
            controller.setValue(PredictAndWinKeys.title, value);
          },
        ),
        _field(
          fieldKey: 'description',
          label: 'وصف المسابقة',
          initial: controller.valueOf(PredictAndWinKeys.description),
          maxLines: 3,
          onChanged: (value) {
            controller.setValue(PredictAndWinKeys.description, value);
          },
        ),
        _field(
          fieldKey: 'prize',
          label: 'الجائزة',
          initial: controller.valueOf(PredictAndWinKeys.prize),
          onChanged: (value) {
            controller.setValue(PredictAndWinKeys.prize, value);
          },
        ),
        _field(
          fieldKey: 'matches',
          label: 'المباريات',
          initial: PredictAndWinMatches.toText(
            PredictAndWinMatches.decode(
              controller.valueOf(PredictAndWinKeys.matches),
            ),
          ),
          maxLines: 6,
          onChanged: (value) {
            controller.setValue(
              PredictAndWinKeys.matches,
              PredictAndWinMatches.encode(value),
            );
          },
        ),
        Text(
          'صيغة كل سطر: المعرّف | الفريق الأول | الفريق الثاني | الموعد',
          style: context.textTheme.bodySmall?.copyWith(
            color: colors.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
