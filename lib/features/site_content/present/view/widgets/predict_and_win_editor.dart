import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/forms/form_section_card.dart';
import '../../../data/site_content_data_src.dart';
import '../../controller/site_content_controller.dart';
import 'predict_and_win_fields.dart';
import 'predict_and_win_keys.dart';

/// مسابقة «توقع واكسب»: التفعيل والنصوص والمباريات وحذف التوقعات بعد التسليم.
class PredictAndWinEditor extends StatefulWidget {
  const PredictAndWinEditor({super.key, required this.controller});

  static const enabledKey = 'predict_and_win_enabled';
  static const titleKey = 'predict_and_win_title';
  static const descriptionKey = 'predict_and_win_description';
  static const prizeKey = 'predict_and_win_prize';
  static const matchesKey = 'predict_and_win_matches_json';

  final SiteContentController controller;

  @override
  State<PredictAndWinEditor> createState() {
    return _PredictAndWinEditorState();
  }
}

class _PredictAndWinEditorState extends State<PredictAndWinEditor> {
  bool _deleting = false;

  Future<void> _deletePredictions() async {
    setState(() {
      _deleting = true;
    });
    try {
      final count = await SiteContentDataSrc().deletePredictions();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم حذف $count توقع')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر حذف التوقعات')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _deleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormSectionCard(
      icon: Icons.emoji_events_outlined,
      tint: context.colorScheme.primary,
      title: 'توقع واكسب',
      subtitle: 'تظهر المسابقة في الموقع فقط عند تفعيلها هنا',
      children: [
        Row(
          children: [
            const Expanded(child: Text('إظهار المسابقة في الموقع')),
            Switch(
              key: const ValueKey('predict-enabled'),
              value:
                  widget.controller.valueOf(PredictAndWinKeys.enabled) ==
                  'true',
              onChanged: (value) {
                widget.controller.setValue(
                  PredictAndWinKeys.enabled,
                  value.toString(),
                );
              },
            ),
          ],
        ),
        PredictAndWinFields(controller: widget.controller),
        SizedBox(height: 8.h),
        OutlinedButton.icon(
          onPressed: _deleting ? null : _deletePredictions,
          icon: const Icon(Icons.delete_outline),
          label: Text(_deleting ? 'جارٍ الحذف...' : 'حذف توقعات المسابقة'),
        ),
      ],
    );
  }
}
