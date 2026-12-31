import 'package:material_ui/material_ui.dart';

/// Categories of bookmarkable educational content in Cashora.
enum BookmarkType {
  lesson('Lesson', Icons.shield_outlined),
  safetyTip('Safety Tip', Icons.lightbulb_outline),
  customerRight('Customer Right', Icons.account_balance_outlined);

  const BookmarkType(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Represents a locally saved Cashora bookmark.
class BookmarkItem {
  const BookmarkItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.detail,
  });

  final String id;
  final BookmarkType type;
  final String title;
  final String subtitle;
  final String detail;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'type': type.name,
    'title': title,
    'subtitle': subtitle,
    'detail': detail,
  };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? BookmarkType.lesson.name;
    final parsedType = BookmarkType.values.firstWhere(
      (t) => t.name == typeName,
      orElse: () => BookmarkType.lesson,
    );
    return BookmarkItem(
      id: json['id'] as String? ?? '',
      type: parsedType,
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String? ?? '',
      detail: json['detail'] as String? ?? '',
    );
  }
}
