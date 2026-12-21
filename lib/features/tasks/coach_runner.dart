import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/coach_service.dart';
import '../../ui/labels.dart';

/// Runs a coach evaluation and handles "no model and no fallback".
/// Returns null when the evaluation could not run.
Future<CoachFeedback?> runCoach(
  BuildContext context,
  Future<CoachFeedback> Function() evaluate,
) async {
  try {
    return await evaluate();
  } on CoachUnavailableException {
    if (!context.mounted) return null;
    final l = context.l10n;
    final open = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.coachTitle),
        content: Text(l.coachUnavailable),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.actionClose),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.openSettings),
          ),
        ],
      ),
    );
    if (open == true && context.mounted) context.push('/settings');
    return null;
  }
}
