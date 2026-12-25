import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_info.dart';
import '../../data/settings_repository.dart';
import '../../services/coach_service.dart';
import '../../l10n/languages.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/tab_kit.dart';
import '../../ui/language_picker.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../../state/account_providers.dart';
import '../coach/model_status.dart';
import 'account_section.dart';
import 'study_section.dart';

/// Settings: the account, then short groups of rows. The offline pack has
/// its own page ([CoachPackScreen]) so this one stays light.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final modelState = ref.watch(coachModelProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final packStatus = switch (modelState) {
      ModelReady() => l.modelReady,
      ModelDownloading(:final percent) => l.modelDownloading(percent),
      _ => l.modelNotInstalled,
    };

    return Scaffold(
      appBar: tabAppBar(context, l.settingsTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: [
          const Reveal(child: ProfileCard()),
          const SizedBox(height: Space.xl),
          const Reveal(index: 1, child: StudySection()),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 2,
            child: SettingsGroup(
              title: l.preferences,
              children: [
                SettingsTile(
                  icon: Icons.person_outline,
                  title: l.displayName,
                  subtitle: s.userName.isEmpty ? l.nameNotSet : s.userName,
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editName(context, ref, s.userName),
                ),
                SettingsTile(
                  icon: Icons.language,
                  title: l.language,
                  subtitle: s.languageCode == null
                      ? l.languageSystem
                      : (languageByCode(s.languageCode)?.nativeName ??
                            l.languageSystem),
                  onTap: () => showLanguagePicker(context, ref),
                ),
                SettingsTile(
                  icon: Icons.translate,
                  title: l.explanationsInEnglish,
                  subtitle: l.explanationsInEnglishHint,
                  value: s.explanationsInEnglish,
                  onChanged: (v) => notifier.update(
                    (x) => x.copyWith(explanationsInEnglish: v),
                  ),
                ),
                ...soundTiles(context, ref),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 3,
            child: SettingsGroup(
              title: l.coachTitle,
              children: [
                SettingsTile(
                  icon: Icons.memory,
                  title: l.offlineCoach,
                  subtitle: '${s.coachModel.label(l)} • $packStatus',
                  onTap: () => context.push('/settings/coach'),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 4,
            child: SettingsGroup(
              title: l.progressHeader,
              children: [
                SettingsTile(
                  icon: Icons.replay,
                  title: l.retakeDiagnostic,
                  onTap: () => context.push('/diagnostic'),
                ),
                SettingsTile(
                  icon: Icons.delete_outline,
                  title: l.resetProgress,
                  danger: true,
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    if (await confirm(context, l.resetConfirm, l.resetAction) &&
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
          const Reveal(index: 5, child: AccountGroup()),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                      Text(
                        l.estimateDisclaimer,
                        style: context.text.bodyMedium,
                      ),
                      const SizedBox(height: Space.sm),
                      Text(l.trademark, style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Future<bool> confirm(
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

/// Settings > Offline Analysis Pack: what is sent to the server, the
/// pack's state and version, and the rubric used without it.
class CoachPackScreen extends ConsumerWidget {
  const CoachPackScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final modelState = ref.watch(coachModelProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final busy = modelState is ModelDownloading;
    return Scaffold(
      appBar: AppBar(title: Text(l.offlineCoach)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: [
          // What leaves the phone to be analysed comes first.
          Reveal(
            child: AppCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const IconTile(icon: Icons.shield_outlined, size: 40),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            l.engineBadge,
                            style: context.text.titleMedium,
                          ),
                        ),
                        const SizedBox(height: Space.xs),
                        Text(l.engineNote, style: context.text.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.lg),
          Reveal(
            index: 1,
            child: AppCard(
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
                  if (modelState is ModelReady)
                    Row(
                      children: [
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
                              final ok = await SettingsScreen.confirm(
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
                      ],
                    )
                  else
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () => ref
                                .read(coachModelProvider.notifier)
                                .download(),
                      icon: const Icon(Icons.download, size: 20),
                      label: Text(l.downloadModel),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.lg),
          Reveal(
            index: 2,
            child: SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.rule,
                  title: l.ruleFallback,
                  subtitle: l.ruleFallbackHint,
                  value: s.ruleFallback,
                  onChanged: (v) =>
                      notifier.update((x) => x.copyWith(ruleFallback: v)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
