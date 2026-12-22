import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../state/account_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// The in-app inbox. Opening it marks everything read.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final ids = await ref.read(databaseProvider).markAllNotificationsRead();
      await ref.read(syncServiceProvider).markRead(ids);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final signedIn = ref.watch(authProvider.select((a) => a.signedIn));
    final items = ref.watch(notificationsProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: Text(l.notificationsTitle)),
      body: items.isEmpty
          ? _Empty(
              text: signedIn ? l.notificationsEmpty : l.notificationsSignIn,
            )
          : ListView.separated(
              padding: const EdgeInsets.all(Space.page),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: Space.sm),
              itemBuilder: (context, i) => _NotificationTile(items[i]),
            ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile(this.n);
  final InboxNotification n;

  @override
  Widget build(BuildContext context) {
    final when = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    ).add_Hm().format(n.createdAt);
    final route = switch (n.kind) {
      'content_release' => '/courses',
      _ => null,
    };
    return AppCard(
      highlighted: !n.read,
      onTap: route == null ? null : () => context.push(route),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            n.kind == 'content_release'
                ? Icons.library_add_outlined
                : Icons.notifications_outlined,
            color: context.brand.royal,
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(n.title, style: context.text.titleMedium),
                if (n.body.isNotEmpty) ...[
                  const SizedBox(height: Space.xs),
                  Text(n.body, style: context.text.bodyMedium),
                ],
                const SizedBox(height: Space.xs),
                Text(
                  when,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (route != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(Space.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_none,
            size: 48,
            color: context.colors.onSurfaceVariant,
          ),
          const SizedBox(height: Space.md),
          Text(
            text,
            textAlign: TextAlign.center,
            style: context.text.bodyLarge,
          ),
        ],
      ),
    ),
  );
}
