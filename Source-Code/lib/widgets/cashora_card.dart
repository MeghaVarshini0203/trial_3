import 'package:material_ui/material_ui.dart';

/// Reusable Material 3 card container with optional tap interaction.
class CashoraCard extends StatelessWidget {
  const CashoraCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.color,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);

    return Card(
      color: color,
      child: onTap != null
          ? InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onTap,
              child: content,
            )
          : content,
    );
  }
}
