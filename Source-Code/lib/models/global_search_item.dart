import 'package:material_ui/material_ui.dart';

import '../routes/app_routes.dart';
import 'atm_solution.dart';
import 'customer_right.dart';
import 'daily_safety_tip.dart';
import 'fraud_threat.dart';
import 'safety_module.dart';

/// Content sources indexed by Cashora's global search.
enum SearchSourceType {
  lesson('Lesson', Icons.shield_outlined),
  fraud('Fraud Type', Icons.gpp_maybe_outlined),
  customerRight('Customer Right', Icons.account_balance_outlined),
  solution('ATM Problem & Solution', Icons.build_circle_outlined),
  safetyTip('Safety Tip', Icons.lightbulb_outline);

  const SearchSourceType(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Unified searchable entry across all Cashora modules.
class GlobalSearchItem {
  const GlobalSearchItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.keywords,
    required this.route,
    this.moduleCategory,
  });

  final String id;
  final SearchSourceType type;
  final String title;
  final String subtitle;
  final String keywords;
  final String route;
  final String? moduleCategory;
}

/// Builds and queries Cashora's global search index.
abstract final class GlobalSearchIndex {
  static const List<String> suggestions = [
    'skimming',
    'PIN',
    'retained card',
    'T + 5',
    '1930',
    'cash not received',
  ];

  static const List<String> safetyTips = [
    'Always tug gently on the card reader bezel before inserting your card to spot loose skimming overlays.',
    'Cup your free hand over the keypad when entering your PIN—even if nobody is standing behind you.',
    'If an ATM retains your card, never accept help from strangers; block the card immediately via your bank app.',
    'Prefer ATMs inside well-lit bank branches over isolated street kiosks, especially after dark.',
  ];

  static List<GlobalSearchItem> get allItems {
    return [
      for (final m in SafetyModule.catalog)
        GlobalSearchItem(
          id: 'lesson_${m.id}',
          type: SearchSourceType.lesson,
          title: m.title,
          subtitle: m.summary,
          keywords: '${m.category} ${m.explanation} ${m.example}',
          route: AppRoutes.modules,
          moduleCategory: m.category,
        ),
      for (final f in FraudThreat.catalog)
        GlobalSearchItem(
          id: 'fraud_${f.id}',
          type: SearchSourceType.fraud,
          title: f.title,
          subtitle: f.summary,
          keywords:
              '${f.severity} ${f.warningSigns.join(' ')} ${f.preventionTips.join(' ')}',
          route: AppRoutes.fraud,
        ),
      for (final r in CustomerRight.catalog)
        GlobalSearchItem(
          id: 'right_${r.id}',
          type: SearchSourceType.customerRight,
          title: r.title,
          subtitle: r.summary,
          keywords: '${r.category} ${r.details.join(' ')} ${r.sourceTitle}',
          route: AppRoutes.rights,
        ),
      for (final s in AtmSolution.catalog)
        GlobalSearchItem(
          id: 'solution_${s.id}',
          type: SearchSourceType.solution,
          title: s.title,
          subtitle: s.summary,
          keywords: '${s.urgency} ${s.timelineHint} ${s.steps.join(' ')}',
          route: AppRoutes.solutions,
        ),
      for (final tip in DailySafetyTip.catalog)
        GlobalSearchItem(
          id: tip.id,
          type: SearchSourceType.safetyTip,
          title: tip.title,
          subtitle: tip.tip,
          keywords: '${tip.category} ${tip.tip}',
          route: AppRoutes.dailyTips,
        ),
    ];
  }

  static List<GlobalSearchItem> search(String rawQuery) {
    final query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) return const <GlobalSearchItem>[];
    return allItems.where((item) {
      return item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.keywords.toLowerCase().contains(query) ||
          item.type.label.toLowerCase().contains(query);
    }).toList();
  }
}
