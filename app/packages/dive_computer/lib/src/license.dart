import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lists libdivecomputer with its LGPL 2.1 text and where to get its source, as the licence asks.
void registerDiveComputerLicense() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString('packages/dive_computer/native/libdivecomputer/COPYING');
    yield LicenseEntryWithLineBreaks(
      ['libdivecomputer'],
      'Reads dives from dive computers. Copyright (C) Jef Driesen and contributors.\n\n'
      'Used unmodified as a separate dynamic library, which can be replaced. Source: '
      'https://github.com/libdivecomputer/libdivecomputer, the version in this app: '
      'https://github.com/pronich/DiveBubble/tree/develop/app/packages/dive_computer/native/libdivecomputer\n\n$text',
    );
  });
}
