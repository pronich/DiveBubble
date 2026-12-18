# dive_computer

Reads dives from Shearwater computers over Bluetooth LE, with one code path on iOS and Android.

- `native/libdivecomputer/`: the unmodified library (LGPL 2.1, see `COPYING` and `SOURCE.txt`).
- `native/dive_computer.c`: a thin bridge that hands Bluetooth packets to the library and parsed dives to Dart.
- `hook/build.dart`: builds both into one dynamic library, so it can be replaced separately from the app.
- `lib/testing.dart`: a made-up Peregrine for tests and screenshots. Its dives are generated, not anyone's real ones.

To update the library, replace `native/libdivecomputer/src` and `include` and note the commit in `SOURCE.txt`.
