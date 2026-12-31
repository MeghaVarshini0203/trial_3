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

    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              accent.withValues(alpha: 0.20),
              accent.withValues(alpha: 0.10),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          border: Border.all(
            color: accent.withValues(alpha: 0.18),
            width: 1,
          ),
        ),
        child: Icon(icon, color: accent, size: iconSize),
      ),
    );
  }
}
