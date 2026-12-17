import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../data/services/attachment_cache_service.dart';
import '../../../../domain/entities/dive_log_entry.dart';

/// A dive's photo from wherever it is: this phone, the photo cache, or the server.
class DivePhoto extends StatefulWidget {
  DivePhoto({super.key, required DiveLogEntry entry, this.decodeWidth, this.fit = BoxFit.cover})
    : localPath = entry.localPhotoPath,
      url = entry.photoUrl;

  final String? localPath;
  final String? url;

  /// Width in logical pixels to decode at, so a list of thumbnails doesn't hold full-size photos in memory.
  final double? decodeWidth;
  final BoxFit fit;

  @override
  State<DivePhoto> createState() => _DivePhotoState();
}

class _DivePhotoState extends State<DivePhoto> {
  File? _file;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(DivePhoto old) {
    super.didUpdateWidget(old);
    if (old.localPath != widget.localPath || old.url != widget.url) _load();
  }

  // The previous picture stays until the next one is ready, so finishing an upload doesn't blink.
  Future<void> _load() async {
    final (path, url) = (widget.localPath, widget.url);
    if (path != null) {
      _file = File(path);
      return;
    }
    if (url == null) return;
    try {
      final file = await AttachmentCacheService.getFile(url);
      if (mounted && url == widget.url) setState(() => _file = file);
    } catch (_) {
      // Offline and never downloaded: the placeholder stays.
    }
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: const SizedBox.expand(),
    );
    final file = _file;
    if (file == null) return placeholder;
    final width = widget.decodeWidth;
    return Image.file(
      file,
      fit: widget.fit,
      width: double.infinity,
      height: double.infinity,
      gaplessPlayback: true,
      cacheWidth: width == null ? null : (width * MediaQuery.devicePixelRatioOf(context)).round(),
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}

class DivePhotoPage extends StatelessWidget {
  const DivePhotoPage({super.key, required this.entry});

  final DiveLogEntry entry;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
    body: InteractiveViewer(
      maxScale: 5,
      child: SizedBox.expand(child: DivePhoto(entry: entry, fit: BoxFit.contain)),
    ),
  );
}
