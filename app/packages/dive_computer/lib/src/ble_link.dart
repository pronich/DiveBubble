import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:universal_ble/universal_ble.dart';

import 'native.dart';

/// Shearwater models by the name they advertise; the exact model comes from the computer itself.
int? shearwaterModel(String? name) => switch (name?.trim().toLowerCase()) {
  'petrel' || 'petrel 2' => 3,
  'perdix' => 5,
  'perdix ai' => 6,
  'nerd 2' => 7,
  'teric' => 8,
  'peregrine' => 9,
  'petrel 3' => 10,
  'perdix 2' => 11,
  'tern' || 'tern tx' => 12,
  'peregrine tx' => 13,
  'perdix 3' => 14,
  _ => null,
};

class BleLink implements DiveLink {
  BleLink._(this._id, this._log);

  static const _services = [
    'fe25c237-0ece-443c-b0aa-e02033e7029d',
    '1aa44039-1667-4b29-87cc-dfecaaf31d97', // Perdix 3
  ];

  final String _id;
  final void Function(String) _log;
  final _packets = StreamController<Uint8List>();
  final _lost = Completer<void>();
  final _subscriptions = <StreamSubscription<Object?>>[];
  late String _service;
  late String _writeTo;
  late bool _withoutResponse;

  @override
  Stream<Uint8List> get packets => _packets.stream;
  @override
  Future<void> get lost => _lost.future;

  static Future<BleLink> open(String deviceId, void Function(String) log) async {
    final link = BleLink._(deviceId, log);
    try {
      await link._open();
      return link;
    } catch (_) {
      await link.close();
      rethrow;
    }
  }

  Future<void> _open() async {
    try {
      await UniversalBle.connect(_id, timeout: const Duration(seconds: 20));
    } catch (error) {
      // Android often refuses the first attempt and accepts the second.
      _log('First attempt failed: $error');
      await Future<void>.delayed(const Duration(seconds: 1));
      await UniversalBle.connect(_id, timeout: const Duration(seconds: 20));
    }
    _subscriptions.add(
      UniversalBle.connectionChangeStream(_id).listen((change) {
        if (change.isConnected || _lost.isCompleted) return;
        _log('Connection lost: ${change.error ?? 'no reason given'}');
        _lost.complete();
      }),
    );
    if (Platform.isAndroid) {
      await _optional('MTU', () => UniversalBle.requestMtu(_id, 247));
      await _optional(
        'fast connection',
        () => UniversalBle.requestConnectionPriority(_id, BleConnectionPriority.highPerformance),
      );
    }

    final services = await UniversalBle.discoverServices(_id);
    final service = services.where((s) => _services.contains(s.uuid.toLowerCase())).firstOrNull;
    if (service == null) throw StateError('No Shearwater service: ${services.map((s) => s.uuid).join(', ')}');
    for (final c in service.characteristics) {
      _log('Characteristic ${c.uuid}: ${c.properties.map((p) => p.name).join(', ')}');
    }
    bool can(BleCharacteristic c, CharacteristicProperty p) => c.properties.contains(p);
    final writer = service.characteristics
        .where((c) => can(c, CharacteristicProperty.write) || can(c, CharacteristicProperty.writeWithoutResponse))
        .firstOrNull;
    final reader = service.characteristics
        .where((c) => can(c, CharacteristicProperty.notify) || can(c, CharacteristicProperty.indicate))
        .firstOrNull;
    if (writer == null || reader == null) throw StateError('No characteristics to talk over');
    _service = service.uuid;
    _writeTo = writer.uuid;
    _withoutResponse = can(writer, CharacteristicProperty.writeWithoutResponse);
    _subscriptions.add(
      UniversalBle.characteristicValueStream(_id, reader.uuid, serviceId: _service).listen(_packets.add),
    );
    if (can(reader, CharacteristicProperty.notify)) {
      await UniversalBle.subscribeNotifications(_id, _service, reader.uuid);
    } else {
      await UniversalBle.subscribeIndications(_id, _service, reader.uuid);
    }
  }

  Future<void> _optional(String what, Future<Object?> Function() action) async {
    try {
      final result = await action();
      _log('$what: ${result ?? 'ok'}');
    } catch (error) {
      _log('$what: failed, $error');
    }
  }

  @override
  Future<void> write(Uint8List bytes) => UniversalBle.write(
    _id,
    _service,
    _writeTo,
    bytes,
    withoutResponse: _withoutResponse,
    timeout: const Duration(seconds: 4),
  );

  Future<void> close() async {
    for (final s in _subscriptions) {
      await s.cancel();
    }
    try {
      await UniversalBle.disconnect(_id);
    } catch (error) {
      _log('Disconnect: $error');
    }
    unawaited(_packets.close());
  }
}
