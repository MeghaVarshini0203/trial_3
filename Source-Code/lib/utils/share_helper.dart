import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shared helper for copying and sharing Cashora educational content safely.
abstract final class ShareHelper {
  static Future<void> shareText(
    BuildContext context, {
    required String title,
    required String content,
  }) async {
    final formatted = '$title\n\n$content\n\nShared via Cashora — Your safety, our priority.';
    await Clipboard.setData(ClipboardData(text: formatted));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ready to share: "$title" copied to clipboard.')),
      );
    }
  }
}
