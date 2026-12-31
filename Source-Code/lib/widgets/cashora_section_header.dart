import 'package:material_ui/material_ui.dart';

/// Reusable section title header with an optional trailing action widget.
class CashoraSectionHeader extends StatelessWidget {
  const CashoraSectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: theme.textTheme.titleMedium,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}
