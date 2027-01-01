import 'dart:io';

import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Shows an asset, a network image or a photo picked on the phone.
class CommentImage extends StatelessWidget {
  const CommentImage(this.path, {super.key});

  final String path;

  @override
  Widget build(BuildContext context) {
    if (path.startsWith('assets/') || path.startsWith('http')) {
      return AppImage(path);
    }
    // On web a picked photo is a link, not a file.
    return kIsWeb
        ? Image.network(path, fit: BoxFit.cover)
        : Image.file(File(path), fit: BoxFit.cover);
  }
}
