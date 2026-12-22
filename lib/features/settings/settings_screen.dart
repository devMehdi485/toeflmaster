import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_info.dart';
import '../../data/settings_repository.dart';
import '../../services/coach_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../../state/account_providers.dart';
import '../coach/model_status.dart';
import 'account_section.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final modelState = ref.watch(coachModelProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final busy = modelState is ModelDownloading;

    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          const AccountSection(),
          const SizedBox(height: Space.xl),
          SectionTitle(l.offlineCoach),
          const SizedBox(height: Space.sm),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ModelStatusView(showDownload: false),
                const Divider(height: Space.xl),
                Text(l.modelChoiceLabel, style: context.text.labelLarge),
                RadioGroup<CoachModel>(
                  groupValue: s.coachModel,
                  onChanged: (m) {
                    if (m != null && !busy) {
                      notifier.update((x) => x.copyWith(coachModel: m));
                    }
                  },
                  child: Column(
                    children: [
                      for (final m in CoachModel.values)
                        RadioListTile<CoachModel>(
                          value: m,
                          enabled: !busy,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            '${m.label(l)} • ${l.modelSize((m.sizeBytes / 1e9).toStringAsFixed(1))}',
                            style: context.text.titleMedium,
                          ),
                          subtitle: Text(m.hint(l)),
                        ),
                    ],
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.wifiOnly),
                  value: s.wifiOnlyDownload,
                  onChanged: (v) =>
                      notifier.update((x) => x.copyWith(wifiOnlyDownload: v)),
                ),
                const SizedBox(height: Space.sm),
                Row(
                  children: [
                    if (modelState is ModelReady) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              ref.read(coachModelProvider.notifier).refresh(),
                          child: Text(l.verifyModel),
                        ),
                      ),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final ok = await _confirm(
                              context,
                              l.removeModelConfirm,
                              l.removeModel,
                            );
                            if (ok) {
                              await ref
                                  .read(coachModelProvider.notifier)
                                  .remove();
                            }
                          },
                          child: Text(l.removeModel),
                        ),
                      ),
                    ] else
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () => ref
                                    .read(coachModelProvider.notifier)
                                    .download(),
                          icon: const Icon(Icons.download, size: 20),
                          label: Text(l.downloadModel),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.preferences),
          const SizedBox(height: Space.sm),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.displayName),
                  subtitle: Text(
                    s.userName.isEmpty ? l.nameNotSet : s.userName,
                  ),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editName(context, ref, s.userName),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.language, style: context.text.bodyLarge),
                      const SizedBox(height: Space.sm),
                      SegmentedButton<String>(
                        segments: [
                          ButtonSegment(
                            value: 'system',
                            label: Text(l.languageSystem),
                          ),
                          const ButtonSegment(
                            value: 'en',
                            label: Text('English'),
                          ),
                          const ButtonSegment(
                            value: 'fr',
                            label: Text('Français'),
                          ),
                        ],
                        selected: {s.languageCode ?? 'system'},
                        showSelectedIcon: false,
                        onSelectionChanged: (v) => notifier.update(
                          (x) => x.copyWith(
                            languageCode: () =>
                                v.first == 'system' ? null : v.first,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.targetScore),
                  trailing: DropdownButton<double>(
                    value: s.targetBand,
                    underline: const SizedBox(),
                    items: [
                      for (var b = 3.0; b <= 6.0; b += 0.5)
                        DropdownMenuItem(
                          value: b,
                          child: Text(
                            bandText(context, b),
                            style: monoStyle(context),
                          ),
                        ),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        notifier.update((x) => x.copyWith(targetBand: v));
                      }
                    },
                  ),
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.reminderTime),
                  subtitle: Text(l.reminderNote),
                  trailing: Text(
                    TimeOfDay(
                      hour: s.reminderMinutes ~/ 60,
                      minute: s.reminderMinutes % 60,
                    ).format(context),
                    style: monoStyle(context, size: 15),
                  ),
                  onTap: () async {
                    final t = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay(
                        hour: s.reminderMinutes ~/ 60,
                        minute: s.reminderMinutes % 60,
                      ),
                    );
                    if (t != null) {
                      await notifier.update(
                        (x) =>
                            x.copyWith(reminderMinutes: t.hour * 60 + t.minute),
                      );
                    }
                  },
                ),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.ruleFallback),
                  subtitle: Text(l.ruleFallbackHint),
                  value: s.ruleFallback,
                  onChanged: (v) =>
                      notifier.update((x) => x.copyWith(ruleFallback: v)),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.progressHeader),
          const SizedBox(height: Space.sm),
          AppCard(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.sm,
            ),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.replay),
                  title: Text(l.retakeDiagnostic),
                  onTap: () => context.push('/diagnostic'),
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.delete_outline,
                    color: context.colors.error,
                  ),
                  title: Text(
                    l.resetProgress,
                    style: TextStyle(color: context.colors.error),
                  ),
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    if (await _confirm(
                          context,
                          l.resetConfirm,
                          l.resetAction,
                        ) &&
                        !await resetProgress(ref)) {
                      messenger.showSnackBar(
                        SnackBar(content: Text(l.resetNeedsNetwork)),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.about),
          const SizedBox(height: Space.sm),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.appTitle, style: context.text.titleLarge),
                Text(
                  l.versionLabel(appVersion),
                  style: monoStyle(
                    context,
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(l.estimateDisclaimer, style: context.text.bodyMedium),
                const SizedBox(height: Space.sm),
                Text(l.trademark, style: context.text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Future<bool> _confirm(
    BuildContext context,
    String message,
    String action,
  ) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  static Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String current,
  ) async {
    final l = context.l10n;
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.displayName),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          onSubmitted: (v) => Navigator.pop(c, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, controller.text),
            child: Text(l.actionSave),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name != null) {
      await ref
          .read(settingsProvider.notifier)
          .update((x) => x.copyWith(userName: name.trim()));
    }
  }
}
