import 'dart:async';
import 'dart:typed_data';

import 'native.dart';

/// Answers like a Peregrine over Bluetooth, to test the bridge without one.
class FakePeregrine implements DiveLink {
  FakePeregrine(this.dives, {this.dropAfterPackets, this.replyDelay = Duration.zero});

  /// Raw dives, newest first.
  final List<Uint8List> dives;

  static const serialText = '0000ABCD', serial = 0xABCD;

  /// Breaks the connection after this many packets, to test a lost link.
  final int? dropAfterPackets;

  /// Makes a download last long enough to look at.
  final Duration replyDelay;

  static const _end = 0xC0, _esc = 0xDB, _blockSize = 144;
  static const _manifest = 0xE0000000, _base = 0x80000000;

  final _packets = StreamController<Uint8List>();
  final _lost = Completer<void>();
  final _request = <int>[];
  var _escaped = false;
  var _sent = 0;
  var _upload = Uint8List(0);

  @override
  Stream<Uint8List> get packets => _packets.stream;
  @override
  Future<void> get lost => _lost.future;

  @override
  Future<void> write(Uint8List bytes) async {
    if (_lost.isCompleted) throw StateError('Connection lost');
    for (final byte in bytes.skip(2)) {
      if (byte == _end) {
        final request = List.of(_request);
        _request.clear();
        if (replyDelay > Duration.zero) await Future<void>.delayed(replyDelay);
        if (request.length > 4) _reply(_answer(request.sublist(4)));
      } else if (byte == _esc) {
        _escaped = true;
      } else {
        _request.add(
          !_escaped
              ? byte
              : byte == 0xDC
              ? _end
              : _esc,
        );
        _escaped = false;
      }
    }
  }

  List<int>? _answer(List<int> r) {
    switch (r[0]) {
      case 0x22:
        final value = switch (r[1] << 8 | r[2]) {
          0x8010 => serialText.codeUnits,
          0x8011 => 'V86'.codeUnits,
          0x8060 => [9],
          0x8021 => [1, _base >> 24, 0, 0, 0, 0, 0, 0, 0],
          _ => null,
        };
        return value == null ? [0x7F, 0x22, 0x31] : [0x62, r[1], r[2], ...value];
      case 0x35:
        final address = r[3] << 24 | r[4] << 16 | r[5] << 8 | r[6];
        _upload = address == _manifest ? _list() : _compress(dives[(address - _base) >> 20]);
        return [0x75, 0x10, _blockSize + 2];
      case 0x36:
        // Block numbers start at 1 and wrap at 256, so the reader's place is kept by consuming.
        final size = _upload.length < _blockSize ? _upload.length : _blockSize;
        final block = _upload.sublist(0, size);
        _upload = _upload.sublist(size);
        return [0x76, r[1], ...block];
      case 0x37:
        return [0x77, 0];
    }
    return null;
  }

  Uint8List _list() {
    final list = Uint8List(0x600);
    for (final (i, dive) in dives.indexed) {
      final at = i * 32;
      list.setAll(at, [0xA5, 0xC4]);
      list.setAll(at + 4, dive.sublist(12, 16));
      ByteData.sublistView(list).setUint32(at + 20, i << 20);
    }
    return list;
  }

  /// XOR with the previous 32 bytes, then 9-bit codes: a literal byte or a run of zeros.
  static Uint8List _compress(Uint8List raw) {
    final codes = <int>[];
    var zeros = 0;
    void flush() {
      if (zeros > 0) codes.add(zeros);
      zeros = 0;
    }

    for (var i = 0; i < raw.length; i++) {
      final byte = i < 32 ? raw[i] : raw[i] ^ raw[i - 32];
      if (byte == 0) {
        if (++zeros == 255) flush();
      } else {
        flush();
        codes.add(0x100 | byte);
      }
    }
    flush();
    codes.add(0);
    while (codes.length % 8 != 0) {
      codes.add(0);
    }
    final out = Uint8List(codes.length * 9 ~/ 8);
    for (final (i, code) in codes.indexed) {
      for (var bit = 0; bit < 9; bit++) {
        if (code >> (8 - bit) & 1 == 1) out[(i * 9 + bit) ~/ 8] |= 0x80 >> ((i * 9 + bit) % 8);
      }
    }
    return out;
  }

  void _reply(List<int>? payload) {
    if (payload == null) return;
    final slip = <int>[];
    for (final byte in [0x01, 0xFF, payload.length + 1, 0x00, ...payload]) {
      slip.addAll(switch (byte) {
        _end => [_esc, 0xDC],
        _esc => [_esc, 0xDD],
        _ => [byte],
      });
    }
    slip.add(_end);
    final frames = (slip.length + 17) ~/ 18;
    for (var i = 0; i < frames; i++) {
      if (_lost.isCompleted) return;
      if (dropAfterPackets != null && _sent >= dropAfterPackets!) {
        _lost.complete();
        return;
      }
      _sent++;
      _packets.add(Uint8List.fromList([frames, i, ...slip.skip(i * 18).take(18)]));
    }
  }
}
