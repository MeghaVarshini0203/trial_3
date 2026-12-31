import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/reference_resource.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/responsive_layout.dart';

/// Curated Reference Library for ATM safety info, RBI customer rights,
/// official banking resources, emergency reporting links, and useful contacts.
class ReferenceLibraryScreen extends StatefulWidget {
  const ReferenceLibraryScreen({super.key});

  @override
  State<ReferenceLibraryScreen> createState() => _ReferenceLibraryScreenState();
}

class _ReferenceLibraryScreenState extends State<ReferenceLibraryScreen> {
  ReferenceCategory? _selectedCategory;

  Future<void> _copyResource(ReferenceResource item) async {
    await Clipboard.setData(ClipboardData(text: item.resourceValue));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Copied "${item.resourceValue}" to clipboard.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _selectedCategory == null
        ? ReferenceResource.catalog
        : ReferenceResource.catalog
            .where((r) => r.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Reference Library')),
      body: ResponsiveLayout(
        builder: (context, _) {
          return Column(
            children: [
              SizedBox(
                height: 54,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                  scrollDirection: Axis.horizontal,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: 8),
                    for (final category in ReferenceCategory.values) ...[
                      ChoiceChip(
                        label: Text(category.label),
                        selected: _selectedCategory == category,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    CashoraCard(
                      color: colors.secondary.withValues(alpha: 0.10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            color: colors.secondary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'External Resource Safety: Only official .rbi.org.in, .gov.in, and .org.in domains are listed. Copy links safely instead of scanning unknown QR codes at ATMs.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (final item in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CashoraCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CashoraIconBadge(icon: item.category.icon),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.category.label,
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                                color: colors.secondary,
                                              ),
                                        ),
                                        Text(
                                          item.title,
                                          style: theme.textTheme.titleSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Copy resource',
                                    onPressed: () => _copyResource(item),
                                    icon: Icon(
                                      Icons.copy_outlined,
                                      color: colors.secondary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item.description,
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(height: 8),
                              SelectableText(
                                item.resourceValue,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
