import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

/// Builds libdivecomputer and our bridge into one library, the same way for iOS, Android and macOS.
void main(List<String> args) => build(args, (input, output) async {
  if (!input.config.buildCodeAssets) return;
  final core = Directory.fromUri(input.packageRoot.resolve('native/libdivecomputer/src/'));
  // Windows serial port code; the rest compiles to stubs where a backend is missing.
  const skipped = {'serial_win32.c'};
  final sources = [
    'native/dive_computer.c',
    for (final file in core.listSync().whereType<File>())
      if (file.path.endsWith('.c') && !skipped.contains(file.uri.pathSegments.last))
        'native/libdivecomputer/src/${file.uri.pathSegments.last}',
  ]..sort();
  await CBuilder.library(
    name: 'dive_computer',
    assetName: 'src/native.dart',
    sources: sources,
    includes: ['native', 'native/libdivecomputer/include', 'native/libdivecomputer/src'],
    flags: ['-w', '-fvisibility=hidden'],
    libraries: ['m'],
    defines: {
      'ENABLE_LOGGING': null,
      'HAVE_PTHREAD_H': null,
      'HAVE_STRERROR_R': null,
      'HAVE_CLOCK_GETTIME': null,
      'HAVE_LOCALTIME_R': null,
      'HAVE_GMTIME_R': null,
      'HAVE_TIMEGM': null,
      'HAVE_STRUCT_TM_TM_GMTOFF': null,
    },
  ).run(input: input, output: output);
});
