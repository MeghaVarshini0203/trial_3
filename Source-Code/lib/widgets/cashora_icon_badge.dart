import 'package:material_ui/material_ui.dart';

/// Circular icon badge tinted with the active theme's secondary/accent color.
class CashoraIconBadge extends StatelessWidget {
  const CashoraIconBadge({
    super.key,
    required this.icon,
    this.color,
    this.size = 42,
    this.iconSize = 22,
  });

  final IconData icon;
  final Color? color;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? Theme.of(context).colorScheme.secondary;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: accent, size: iconSize),
    );
  }
}
