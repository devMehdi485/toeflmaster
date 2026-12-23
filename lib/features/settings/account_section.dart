import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/sync/sync_service.dart';
import '../../state/account_providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// "Account & sync" in Settings. Signing in is required to reach the app,
/// so this always shows the signed-in account.
class AccountSection extends ConsumerWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final auth = ref.watch(authProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.accountHeader),
        const SizedBox(height: Space.sm),
        if (auth.signedIn) const AppCard(child: _SignedIn()),
      ],
    );
  }
}

class _SignedIn extends ConsumerWidget {
  const _SignedIn();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final account = ref.watch(authProvider).account!;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: context.brand.royalTint,
              foregroundImage: account.avatarUrl == null
                  ? null
                  : NetworkImage(account.avatarUrl!),
              child: Text(
                (account.displayName.isEmpty
                        ? account.email
                        : account.displayName)
                    .characters
                    .first
                    .toUpperCase(),
                style: TextStyle(color: context.brand.onRoyalTint),
              ),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(account.displayName, style: context.text.titleMedium),
                  Text(account.email, style: context.text.bodySmall),
                ],
              ),
            ),
          ],
        ),
        const Divider(height: Space.xl),
        Row(
          children: [
            Icon(switch (sync.phase) {
              SyncPhase.offline => Icons.cloud_off_outlined,
              SyncPhase.failed => Icons.sync_problem_outlined,
              _ => Icons.cloud_done_outlined,
            }, color: context.colors.onSurfaceVariant),
            const SizedBox(width: Space.sm),
            Expanded(child: Text(status, style: context.text.bodyMedium)),
          ],
        ),
        const SizedBox(height: Space.md),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: sync.phase == SyncPhase.syncing
              ? null
              : ref.read(syncServiceProvider).syncNow,
          icon: const Icon(Icons.sync),
          label: Text(l.syncNow),
        ),
        const SizedBox(height: Space.sm),
        TextButton(
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: () => _signOut(context, ref),
          child: Text(l.signOut),
        ),
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            foregroundColor: context.colors.error,
          ),
          onPressed: () => _delete(context, ref),
          child: Text(l.deleteAccount),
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
