// Gives the right ImageProvider for an asset, a web link or a picked photo.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

// true for a photo chosen from the phone or computer.
bool isDeviceFile(String path) =>
    !path.startsWith('assets/') &&
    !path.startsWith('http') &&
    !path.startsWith('blob:');

ImageProvider imageProviderFor(String path) {
  if (path.startsWith('assets/')) return AssetImage(path);
  // On the web a picked photo is a link, not a file.
  if (kIsWeb || !isDeviceFile(path)) return NetworkImage(path);
  return FileImage(File(path));
}
