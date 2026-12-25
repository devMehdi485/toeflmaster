import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'widgets.dart';

/// The bar at the top of a main tab: a large title, as on Home.
PreferredSizeWidget tabAppBar(
  BuildContext context,
  String title, {
  List<Widget>? actions,
}) => AppBar(
  toolbarHeight: 64,
  title: Text(title, style: context.text.headlineSmall),
  actions: actions,
);

/// An icon on a tinted rounded square, at the start of a card or a row.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.color,
    this.background,
    this.size = 44,
  });

  final IconData icon;
  final Color? color;
  final Color? background;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: background ?? context.brand.royalTint,
      borderRadius: BorderRadius.circular(Radii.md),
    ),
    child: Icon(icon, color: color ?? context.brand.royal, size: size * 0.52),
  );
}

/// A titled group of settings rows in one card, separated by thin lines.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (title != null) ...[
        SectionTitle(title!),
        const SizedBox(height: Space.sm),
      ],
      AppCard(
        padding: const EdgeInsets.symmetric(vertical: Space.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0)
                const Divider(height: 1, indent: Space.lg + 40 + Space.md),
              child,
            ],
          ],
        ),
      ),
    ],
  );
}

/// One row of a [SettingsGroup]: an icon tile, a title and what it is set
/// to. Give [onChanged] for an on/off setting, [onTap] for one that opens.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.value,
    this.onChanged,
    this.danger = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool? value;
  final ValueChanged<bool>? onChanged;

  /// Red, for actions that delete something.
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final error = context.colors.error;
    final leading = danger
        ? IconTile(
            icon: icon,
            size: 40,
            color: error,
            background: error.withValues(alpha: 0.1),
          )
        : IconTile(icon: icon, size: 40);
    final titleText = Text(
      title,
      style: danger ? TextStyle(color: error) : null,
    );
    final sub = subtitle == null ? null : Text(subtitle!);
    const padding = EdgeInsets.symmetric(horizontal: Space.lg);
    if (value != null) {
      return SwitchListTile(
        contentPadding: padding,
        secondary: leading,
        title: titleText,
        subtitle: sub,
        value: value!,
        onChanged: onChanged,
      );
    }
    return ListTile(
      contentPadding: padding,
      minTileHeight: 60,
      leading: leading,
      title: titleText,
      subtitle: sub,
      trailing:
          trailing ?? (onTap == null ? null : const Icon(Icons.chevron_right)),
      onTap: onTap,
    );
  }
}
