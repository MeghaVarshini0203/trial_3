import 'package:material_ui/material_ui.dart';

/// Reusable Material 3 card container with subtle elevation and tap interaction.
class CashoraCard extends StatelessWidget {
  const CashoraCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.semanticsLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final content = Padding(padding: padding, child: child);

    final card = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Card(
        color: color,
        margin: EdgeInsets.zero,
        child: onTap != null
            ? InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: onTap,
                child: content,
              )
            : content,
      ),
    );

    if (semanticsLabel != null) {
      return Semantics(
        container: true,
        button: onTap != null,
        label: semanticsLabel,
        child: card,
      );
    }
    return card;
  }
}
