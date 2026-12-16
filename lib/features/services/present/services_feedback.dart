import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/feedback/app_snackbar.dart';

/// ينفّذ إجراءً على Firestore ويعرض خطأً واضحاً بدل انهيار صامت.
extension ServicesFeedback on BuildContext {
  Future<void> guardServiceAction(Future<void> action) async {
    try {
      await action;
    } catch (error) {
      if (!mounted) return;
      showErrorSnackBar(title: 'تعذّر إتمام العملية', message: '$error');
    }
  }
}
