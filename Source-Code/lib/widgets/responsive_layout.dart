import 'package:material_ui/material_ui.dart';

/// Responsive layout container and breakpoint helpers for Cashora screens.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.builder,
    this.maxWidth = 840,
  });

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 900;

  final double maxWidth;
  final Widget Function(BuildContext context, int columns) builder;

  static int columnsForWidth(double width) {
    if (width >= desktopBreakpoint) return 3;
    if (width >= tabletBreakpoint) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = columnsForWidth(constraints.maxWidth);
            return builder(context, columns);
          },
        ),
      ),
    );
  }
}
