import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The one place that knows the logged in user's profile picture.
class CurrentUser {
  /// Shown until the user picks a picture.
  static const fallbackAvatar = 'assets/images/profiles/profile_6.jpg';
  static const _key = 'avatar_file';

  /// Listen to this to update a screen when the picture changes.
  static final ValueNotifier<String> avatar = _create();

  static ValueNotifier<String> _create() {
    final notifier = ValueNotifier<String>(fallbackAvatar);
    _restore(notifier); // loads the saved picture
    return notifier;
  }

  static Future<void> _restore(ValueNotifier<String> notifier) async {
    if (kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final name = prefs.getString(_key);
      if (name == null) return;

      final folder = await getApplicationDocumentsDirectory();
      final file = File('${folder.path}/$name');
      // Don't replace a picture picked while this was loading.
      if (await file.exists() && notifier.value == fallbackAvatar) {
        notifier.value = file.path;
      }
    } catch (error) {
      debugPrint('Avatar load failed: $error');
    }
  }

  static Future<void> setAvatar(String path) async {
    if (path == avatar.value) return;
    avatar.value = path; // screens update right away
    if (kIsWeb) return; // web cannot keep picked files

    try {
      // The picker's file is temporary, so keep our own copy.
      final folder = await getApplicationDocumentsDirectory();
      final name = 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final copy = await File(path).copy('${folder.path}/$name');

      final prefs = await SharedPreferences.getInstance();
      final oldName = prefs.getString(_key);
      await prefs.setString(_key, name);
      if (avatar.value == path) avatar.value = copy.path;

      if (oldName != null) {
        final old = File('${folder.path}/$oldName');
        if (await old.exists()) await old.delete();
      }
    } catch (error) {
      debugPrint('Avatar save failed: $error');
    }
  }
}
