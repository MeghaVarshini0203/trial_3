import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/bookmark_item.dart';

/// Persists Cashora bookmarks locally using SharedPreferences.
class BookmarkService {
  const BookmarkService();

  static const String _bookmarksKey = 'cashora_bookmarks_v1';

  Future<List<BookmarkItem>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_bookmarksKey);
    if (raw == null || raw.isEmpty) {
      return const <BookmarkItem>[];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(BookmarkItem.fromJson)
        .toList();
  }

  Future<void> saveBookmarks(List<BookmarkItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((item) => item.toJson()).toList());
    await prefs.setString(_bookmarksKey, encoded);
  }
}
