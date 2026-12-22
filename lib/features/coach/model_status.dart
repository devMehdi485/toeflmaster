import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/coach_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Status pill and progress for the on-device model.
class ModelStatusView extends ConsumerWidget {
  const ModelStatusView({super.key, this.showDownload = true});
  final bool showDownload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final state = ref.watch(coachModelProvider);
    final settings = ref.watch(settingsProvider);
    final model = settings.coachModel;
    final (pill, message) = switch (state) {
      ModelReady() => (
        Pill.success(context, l.modelReady, icon: Icons.offline_pin_outlined),
        null,
      ),
      ModelDownloading(:final percent) => (
        Pill.royal(context, l.modelDownloading(percent)),
        null,
      ),
      ModelNotInstalled() => (
        Pill(label: l.modelNotInstalled, outlined: true),
        settings.ruleFallback ? l.usingRules : null,
      ),
      ModelError(:final reason) => (
        Pill.amber(context, l.modelNotInstalled),
        switch (reason) {
          ModelErrorReason.wifiRequired => l.modelErrorWifi,
          ModelErrorReason.downloadFailed => l.modelErrorFailed,
          ModelErrorReason.unsupportedDevice => l.modelErrorDevice,
        },
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.brand.royalTint,
                borderRadius: BorderRadius.circular(Radii.md),
              ),
              child: Icon(Icons.memory, color: context.brand.royal),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${l.offlineCoach} • ${model.label(l)}',
                    style: context.text.titleMedium,
                  ),
                  Text(
                    l.modelSize((model.sizeBytes / 1e9).toStringAsFixed(1)),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            pill,
          ],
        ),
        if (state is ModelDownloading) ...[
          const SizedBox(height: Space.md),
          ThinProgress(value: state.percent / 100, color: context.brand.royal),
        ],
        if (message != null) ...[
          const SizedBox(height: Space.md),
          Text(message, style: context.text.bodySmall),
        ],
        if (showDownload &&
            (state is ModelNotInstalled || state is ModelError)) ...[
          const SizedBox(height: Space.md),
          FilledButton.icon(
            onPressed: () => ref.read(coachModelProvider.notifier).download(),
            icon: const Icon(Icons.download, size: 20),
            label: Text(l.downloadModel),
          ),
        ],
      ],
    );
  }
}
