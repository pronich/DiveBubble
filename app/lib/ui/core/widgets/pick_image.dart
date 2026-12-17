import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../l10n/app_localizations.dart';

/// Returns the local file path to hand to whichever repository upload method, or null if the diver backed out.
Future<String?> pickImage(BuildContext context) async {
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(AppLocalizations.of(context).chooseFromLibrary),
            onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: Text(AppLocalizations.of(context).takeAPhoto),
            onTap: () => Navigator.of(context).pop(ImageSource.camera),
          ),
        ],
      ),
    ),
  );
  if (source == null) return null;

  final picked = await ImagePicker().pickImage(source: source, maxWidth: 1600, imageQuality: 85);
  return picked?.path;
}

/// Gallery-only, since there's no "take multiple photos" in one action with a camera.
Future<List<String>> pickMultipleImages() async {
  final picked = await ImagePicker().pickMultiImage(maxWidth: 1600, imageQuality: 85);
  return picked.map((f) => f.path).toList();
}
