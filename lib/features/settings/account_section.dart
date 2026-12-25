import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/sync/sync_service.dart';
import '../../state/account_providers.dart';
import '../../ui/labels.dart';
import '../../ui/tab_kit.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// The signed-in account at the top of Settings: who, and the sync state
/// with a button to sync now. Signing in is required to reach the app.
class ProfileCard extends ConsumerWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final account = ref.watch(authProvider).account;
    if (account == null) return const SizedBox.shrink();
    final sync = ref.watch(syncStatusProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = switch (sync.phase) {
      SyncPhase.syncing => l.syncRunning,
      SyncPhase.offline => l.syncOffline,
      SyncPhase.failed => l.syncFailed,
      SyncPhase.idle =>
        sync.lastSyncAt == null
            ? l.syncNever
            : l.syncLast(
                DateFormat.yMMMd(locale).add_Hm().format(sync.lastSyncAt!),
              ),
    };
    final name = account.displayName.isEmpty
        ? account.email
        : account.displayName;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: context.brand.royalTint,
                foregroundImage: account.avatarUrl == null
                    ? null
                    : NetworkImage(account.avatarUrl!),
                child: Text(
                  name.characters.first.toUpperCase(),
                  style: context.text.titleLarge?.copyWith(
                    color: context.brand.onRoyalTint,
                  ),
                ),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(account.displayName, style: context.text.titleLarge),
                    Text(
                      account.email,
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.md),
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.md,
              Space.xs,
              Space.xs,
              Space.xs,
            ),
            decoration: BoxDecoration(
              color: context.colors.surfaceContainer,
              borderRadius: BorderRadius.circular(Radii.md),
            ),
            child: Row(
              children: [
                Icon(
                  switch (sync.phase) {
                    SyncPhase.offline => Icons.cloud_off_outlined,
                    SyncPhase.failed => Icons.sync_problem_outlined,
                    _ => Icons.cloud_done_outlined,
                  },
                  size: 20,
                  color: context.colors.onSurfaceVariant,
                ),
                const SizedBox(width: Space.sm),
                Expanded(child: Text(status, style: context.text.bodySmall)),
                IconButton(
                  tooltip: l.syncNow,
                  onPressed: sync.phase == SyncPhase.syncing
                      ? null
                      : ref.read(syncServiceProvider).syncNow,
                  icon: const Icon(Icons.sync),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Signing out and deleting the account, at the bottom of Settings.
class AccountGroup extends ConsumerWidget {
  const AccountGroup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    if (!ref.watch(authProvider).signedIn) return const SizedBox.shrink();
    return SettingsGroup(
      title: l.accountHeader,
      children: [
        SettingsTile(
          icon: Icons.logout,
          title: l.signOut,
          onTap: () => _signOut(context, ref),
        ),
        SettingsTile(
          icon: Icons.person_remove_outlined,
          title: l.deleteAccount,
          danger: true,
          onTap: () => _delete(context, ref),
        ),
      ],
    );
  }

  static Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final auth = ref.read(authProvider.notifier);
    try {
      await auth.signOut();
    } on PendingChangesException catch (e) {
      if (!context.mounted) return;
      final force = await _confirm(
        context,
        l.signOutPending(e.count),
        l.signOutAnyway,
      );
      if (force) await auth.signOut(force: true);
    }
  }

  static Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    if (!await _confirm(context, l.deleteAccountConfirm, l.deleteAccount)) {
      return;
    }
    try {
      await ref.read(authProvider.notifier).deleteAccount();
    } on Object {
      messenger.showSnackBar(SnackBar(content: Text(l.deleteAccountFailed)));
    }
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
}
