@DefaultAsset('package:dive_computer/src/native.dart')
library;

import 'dart:async';
import 'dart:ffi';
import 'dart:isolate';
import 'dart:typed_data';

import 'models.dart';

typedef _EventNative = Void Function(Int32, Int64, Int64, Int64, Pointer<Uint8>, Int32);

final class _Session extends Opaque {}

final class _Sample extends Struct {
  @Double()
  external double time;
  @Double()
  external double depth;
  @Double()
  external double temperature;
  @Double()
  external double decoDepth;
  @Int32()
  external int decoType;
  @Int32()
  external int decoTime;
  @Int32()
  external int tts;
  @Int32()
  external int gas;
  @Int32()
  external int cns;
  @Int32()
  external int gf99;
}

final class _Dive extends Struct {
  @Int32()
  external int status;
  @Int32()
  external int year;
  @Int32()
  external int month;
  @Int32()
  external int day;
  @Int32()
  external int hour;
  @Int32()
  external int minute;
  @Int32()
  external int second;
  @Int32()
  external int diveTime;
  @Int32()
  external int gfLow;
  @Int32()
  external int gfHigh;
  @Double()
  external double maxDepth;
  @Int32()
  external int gasCount;
  @Int32()
  external int sampleCount;
  @Array(20)
  external Array<Double> oxygen;
  @Array(20)
  external Array<Double> helium;
  external Pointer<_Sample> samples;
}

@Native<Pointer<_Session> Function(Pointer<NativeFunction<_EventNative>>)>(symbol: 'dp_new')
external Pointer<_Session> _new(Pointer<NativeFunction<_EventNative>> callback);
@Native<Void Function(Pointer<_Session>)>(symbol: 'dp_delete')
external void _delete(Pointer<_Session> session);
@Native<Void Function(Pointer<_Session>, Pointer<Uint8>, Int32)>(symbol: 'dp_push')
external void _push(Pointer<_Session> session, Pointer<Uint8> data, int size);
@Native<Void Function(Pointer<_Session>, Int32)>(symbol: 'dp_write_done')
external void _writeDone(Pointer<_Session> session, int ok);
@Native<Void Function(Pointer<_Session>, Uint32, Uint32)>(symbol: 'dp_known')
external void _known(Pointer<_Session> session, int serial, int dive);
@Native<Void Function(Pointer<_Session>)>(symbol: 'dp_ask')
external void _ask(Pointer<_Session> session);
@Native<Void Function(Pointer<_Session>, Pointer<Uint32>, Int32)>(symbol: 'dp_choose')
external void _choose(Pointer<_Session> session, Pointer<Uint32> dives, int count);
@Native<Void Function(Pointer<_Session>)>(symbol: 'dp_lost')
external void _lost(Pointer<_Session> session);
@Native<Void Function(Pointer<_Session>)>(symbol: 'dp_cancel')
external void _cancel(Pointer<_Session> session);
@Native<Int32 Function(Pointer<_Session>, Uint32, Int32)>(symbol: 'dp_download')
external int _download(Pointer<_Session> session, int model, int limit);
@Native<Pointer<_Dive> Function(Uint32, Pointer<Uint8>, Int32)>(symbol: 'dp_parse')
external Pointer<_Dive> _parse(int model, Pointer<Uint8> data, int size);
@Native<Void Function(Pointer<_Dive>)>(symbol: 'dp_dive_free')
external void _diveFree(Pointer<_Dive> dive);
@Native<Void Function(Pointer<Void>)>(symbol: 'dp_free')
external void _free(Pointer<Void> data);
@Native<Pointer<Uint8> Function(Int32)>(symbol: 'dp_alloc')
external Pointer<Uint8> _alloc(int size);

Pointer<Uint8> _copy(Uint8List bytes) {
  final pointer = _alloc(bytes.length);
  if (pointer == nullptr) throw StateError('Out of memory');
  pointer.asTypedList(bytes.length).setAll(0, bytes);
  return pointer;
}

/// The Bluetooth side of a connected dive computer.
abstract interface class DiveLink {
  /// One event per notification, never joined or split.
  Stream<Uint8List> get packets;

  /// Completes when the connection drops.
  Future<void> get lost;

  Future<void> write(Uint8List bytes);
}

/// Result codes of libdivecomputer.
const statusOk = 0;

class Download {
  Download({
    required this.link,
    required this.model,
    this.limit = 0x7FFFFFFF,
    this.newestKnown = const {},
    this.choose,
    this.onDive,
    this.onProgress,
    this.onInfo,
    this.onLog,
  });

  final DiveLink link;
  final int model;
  final int limit;

  /// Serial number to the id of the newest dive already loaded from it.
  final Map<int, String> newestKnown;

  /// When set, the computer's list comes first and only the dives picked here are read.
  final ChooseDives? choose;
  final void Function(String id, Uint8List raw)? onDive;
  final void Function(double fraction)? onProgress;
  final void Function(ComputerInfo info)? onInfo;
  final void Function(String line)? onLog;

  Pointer<_Session>? _session;

  void cancel() {
    final session = _session;
    if (session != null) _cancel(session);
  }

  /// Runs the whole download; returns libdivecomputer's status and the number of dives read.
  Future<(int, int)> run() async {
    final done = Completer<(int, int)>();
    final listed = <ListedDive>[];
    void onEvent(int kind, int a, int b, int c, Pointer<Uint8> data, int size) {
      final bytes = size > 0 ? Uint8List.fromList(data.asTypedList(size)) : Uint8List(0);
      if (data != nullptr) _free(data.cast());
      switch (kind) {
        case 1:
          _send(bytes);
        case 2:
          onDive?.call(_id(a), bytes);
        case 3:
          if (b > 0) onProgress?.call(a / b);
        case 4:
          onInfo?.call((model: a, firmware: b, serial: c));
        case 5:
          onLog?.call(String.fromCharCodes(bytes));
        case 6:
          done.complete((a, b));
        case 7:
          listed.add(_listed(a, b));
        case 8:
          unawaited(_answer(listed));
      }
    }

    final callback = NativeCallable<_EventNative>.listener(onEvent);
    final session = _new(callback.nativeFunction);
    if (session == nullptr) {
      callback.close();
      throw StateError('Out of memory');
    }
    _session = session;
    newestKnown.forEach((serial, id) => _known(session, serial, int.parse(id, radix: 16)));
    if (choose != null) _ask(session);
    final packets = link.packets.listen((packet) {
      if (packet.isEmpty) return;
      final data = _copy(packet);
      _push(session, data, packet.length);
      _free(data.cast());
    });
    unawaited(
      link.lost.then((_) {
        if (_session != null) _lost(session);
      }),
    );

    final address = session.address, model = this.model, limit = this.limit;
    try {
      // The native call blocks, so it gets its own isolate; events come back here.
      await _runBlocking(address, model, limit);
      return await done.future;
    } finally {
      _session = null;
      await packets.cancel();
      callback.close();
      _delete(session);
    }
  }

  static String _id(int mark) => (mark & 0xFFFFFFFF).toRadixString(16).padLeft(8, '0');

  // Shearwater counts seconds of its own wall clock as if it were UTC.
  static ListedDive _listed(int start, int end) {
    final at = DateTime.fromMillisecondsSinceEpoch(start * 1000, isUtc: true);
    final seconds = end - start;
    return ListedDive(
      id: _id(start),
      start: DateTime(at.year, at.month, at.day, at.hour, at.minute, at.second),
      seconds: seconds > 0 && seconds < 24 * 3600 ? seconds : null,
    );
  }

  Future<void> _answer(List<ListedDive> listed) async {
    List<String>? ids;
    try {
      ids = await choose!(List.unmodifiable(listed));
    } catch (error) {
      onLog?.call('choosing dives: $error');
    }
    final session = _session;
    if (session == null) return;
    if (ids == null) return _cancel(session);
    final marks = _alloc(ids.length * 4 + 4).cast<Uint32>();
    for (final (i, id) in ids.indexed) {
      marks[i] = int.parse(id, radix: 16);
    }
    _choose(session, marks, ids.length);
    _free(marks.cast());
  }

  static Future<int> _runBlocking(int address, int model, int limit) =>
      Isolate.run(() => _download(Pointer.fromAddress(address), model, limit));

  Future<void> _send(Uint8List bytes) async {
    var ok = 1;
    try {
      await link.write(bytes);
    } catch (error) {
      ok = 0;
      onLog?.call('Bluetooth write failed: $error');
    }
    final session = _session;
    if (session != null) _writeDone(session, ok);
  }
}

/// Parses one raw dive; throws [FormatException] with libdivecomputer's status.
ComputerDive parseDive(String id, int model, Uint8List raw) {
  final data = _copy(raw);
  final pointer = _parse(model, data, raw.length);
  _free(data.cast());
  if (pointer == nullptr) throw StateError('Out of memory');
  try {
    final dive = pointer.ref;
    if (dive.status != statusOk) throw FormatException('Could not parse the dive, status ${dive.status}');
    final all = [for (var i = 0; i < dive.sampleCount; i++) dive.samples[i]];
    final seconds = dive.diveTime >= 0 ? dive.diveTime : (all.isEmpty ? 0 : all.last.time.round());
    final underwater = <_Sample>[];
    for (final s in all) {
      // A chart needs time to move forward, whatever the computer wrote.
      final isLater = underwater.isEmpty || s.time > underwater.last.time;
      if (s.time <= seconds && !s.depth.isNaN && isLater) underwater.add(s);
    }
    final deepest = underwater.fold(0.0, (max, s) => s.depth > max ? s.depth : max);
    final used = {
      for (final s in underwater)
        if (s.gas >= 0 && s.gas < dive.gasCount) s.gas,
    };
    // A computer with a single gas set up doesn't have to say that it was the one used.
    if (used.isEmpty && dive.gasCount == 1) used.add(0);
    return ComputerDive(
      id: id,
      start: DateTime(dive.year, dive.month, dive.day, dive.hour, dive.minute, dive.second),
      seconds: seconds,
      maxDepth: dive.maxDepth.isNaN ? deepest : dive.maxDepth,
      gases: [
        for (final i in used)
          if ((dive.oxygen[i] * 100).round() case final o2 when o2 > 0) (o2: o2, he: (dive.helium[i] * 100).round()),
      ],
      samples: [
        for (final (i, s) in underwater.indexed)
          ComputerSample(
            seconds: s.time.round(),
            depth: s.depth,
            temperature: s.temperature.isNaN ? null : s.temperature,
            // Deco type 0 is NDL and 2 a deco stop; the first point's 0 min is not worked out yet.
            ndl: s.decoType == 0 && !(i == 0 && s.decoTime == 0) ? s.decoTime : null,
            stop: s.decoType == 2 ? s.decoDepth : null,
            cns: s.cns >= 0 ? s.cns : null,
            gf99: s.gf99 >= 0 ? s.gf99 : null,
          ),
      ],
      original: ComputerOriginal(format: 'shearwater', model: model, bytes: Uint8List.fromList(raw)),
    );
  } finally {
    _diveFree(pointer);
  }
}
