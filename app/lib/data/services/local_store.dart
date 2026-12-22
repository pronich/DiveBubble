import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Small JSON documents and photos kept on the phone, so the dive log opens and accepts dives without a connection.
class LocalStore {
  LocalStore({Future<Directory> Function()? root}) : _root = root ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _root;
  Future<Directory>? _dir;

  // One write at a time: two overlapping saves of a file could leave the older one on disk.
  Future<void> _writes = Future.value();

  Future<Directory> _directory() => _dir ??= () async {
    final dir = Directory('${(await _root()).path}/dive_log');
    await Directory('${dir.path}/photos').create(recursive: true);
    await Directory('${dir.path}/originals').create(recursive: true);
    return dir;
  }();

  /// Null when there is nothing stored, or when it can't be read.
  Future<Map<String, dynamic>?> read(String name) async {
    if (kIsWeb) return null;
    try {
      final file = File('${(await _directory()).path}/$name.json');
      if (!await file.exists()) return null;
      return jsonDecode(await file.readAsString()) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('local store: could not read $name: $e');
      return null;
    }
  }

  Future<void> write(String name, Map<String, dynamic> json) {
    if (kIsWeb) return Future.value();
    final text = jsonEncode(json);
    return _queue(() async {
      // Written aside and renamed, so a crash halfway leaves the previous file intact.
      final path = '${(await _directory()).path}/$name.json';
      await File('$path.tmp').writeAsString(text, flush: true);
      await File('$path.tmp').rename(path);
    });
  }

  Future<void> delete(String name) {
    if (kIsWeb) return Future.value();
    return _queue(() async {
      final file = File('${(await _directory()).path}/$name.json');
      if (await file.exists()) await file.delete();
    });
  }

  Future<void> _queue(Future<void> Function() job) {
    final result = _writes.then((_) => job());
    _writes = result.catchError((_) {});
    return result;
  }

  /// Photos are referred to by file name only: the app's folder moves when iOS updates the app.
  Future<String> photosPath() async => kIsWeb ? '' : '${(await _directory()).path}/photos';

  Future<void> addPhoto(String sourcePath, String name) async {
    await File(sourcePath).copy('${await photosPath()}/$name');
  }

  Future<void> deletePhoto(String name) async {
    final file = File('${await photosPath()}/$name');
    if (await file.exists()) await file.delete();
  }

  /// A computer's bytes for one dive, kept until the server has them.
  Future<void> addOriginal(String name, List<int> bytes) async {
    if (kIsWeb) return;
    await File('${(await _directory()).path}/originals/$name').writeAsBytes(bytes, flush: true);
  }

  /// Null when it is gone.
  Future<List<int>?> readOriginal(String name) async {
    if (kIsWeb) return null;
    final file = File('${(await _directory()).path}/originals/$name');
    return await file.exists() ? file.readAsBytes() : null;
  }

  Future<void> deleteOriginal(String name) async {
    if (kIsWeb) return;
    final file = File('${(await _directory()).path}/originals/$name');
    if (await file.exists()) await file.delete();
  }
}
