/// Reads dives from Shearwater computers over Bluetooth.
library;

export 'src/models.dart';
// The web has no native code, so there the reader only says that Bluetooth isn't available.
export 'src/unsupported_reader.dart' if (dart.library.ffi) 'src/shearwater_reader.dart';
export 'src/license.dart';
