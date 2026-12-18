import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:universal_ble/universal_ble.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'ble_link.dart';
import 'models.dart';
import 'native.dart';

void _log(String line) {
  if (kDebugMode) debugPrint('dive computer: $line');
}

class ShearwaterReader implements DiveComputerReader {
  const ShearwaterReader();

  @override
  Stream<FoundComputer> search() {
    final seen = <String>{};
    StreamSubscription<BleDevice>? scan;
    late final StreamController<FoundComputer> found;
    var cancelled = false;

    Future<void> start() async {
      try {
        await _checkBluetooth();
        if (cancelled) return;
        scan = UniversalBle.scanStream.listen((device) {
          if (shearwaterModel(device.name) == null || !seen.add(device.deviceId)) return;
          found.add(FoundComputer(deviceId: device.deviceId, name: device.name!.trim()));
        });
        await UniversalBle.startScan();
        // Cancelled while the scan was starting: nobody else would stop it.
        if (cancelled) await UniversalBle.stopScan();
      } catch (error) {
        _log('search: $error');
        if (cancelled) return;
        found.addError(error is SearchException ? error : const SearchException(SearchProblem.notAllowed));
        await found.close();
      }
    }

    found = StreamController(
      onListen: start,
      onCancel: () async {
        cancelled = true;
        await scan?.cancel();
        try {
          await UniversalBle.stopScan();
        } catch (error) {
          _log('stop search: $error');
        }
      },
    );
    return found.stream;
  }

  Future<void> _checkBluetooth() async {
    if (await UniversalBle.getBluetoothAvailabilityState() == AvailabilityState.unsupported) {
      throw const SearchException(SearchProblem.notSupported);
    }
    try {
      await UniversalBle.requestPermissions();
    } catch (error) {
      _log('permissions: $error');
      throw const SearchException(SearchProblem.notAllowed);
    }
    // Right after the app starts iOS answers "unknown" or "resetting" for a moment.
    for (var i = 0; i < 10; i++) {
      switch (await UniversalBle.getBluetoothAvailabilityState()) {
        case AvailabilityState.poweredOn:
          return;
        case AvailabilityState.poweredOff:
          throw const SearchException(SearchProblem.bluetoothOff);
        case AvailabilityState.unauthorized:
          throw const SearchException(SearchProblem.notAllowed);
        case AvailabilityState.unsupported:
          throw const SearchException(SearchProblem.notSupported);
        case AvailabilityState.unknown || AvailabilityState.resetting:
          await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }
  }

  @override
  Reading read(
    FoundComputer computer, {
    required Map<int, String> newestKnown,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
    ChooseDives? choose,
  }) => LinkReading(
    // Reading many dives takes minutes, and a locked phone would break the connection.
    onStart: WakelockPlus.enable,
    onEnd: WakelockPlus.disable,
    connect: () async {
      final link = await BleLink.open(computer.deviceId, _log);
      return (link, link.close);
    },
    model: shearwaterModel(computer.name) ?? 9,
    newestKnown: newestKnown,
    choose: choose,
    onInfo: onInfo,
    onDive: onDive,
    onProgress: onProgress,
  );
}

/// One download over any link, so tests and screenshots take the same path as a real computer.
class LinkReading implements Reading {
  LinkReading({
    required Future<(DiveLink, Future<void> Function())> Function() connect,
    required int model,
    required Map<int, String> newestKnown,
    ChooseDives? choose,
    Future<void> Function()? onStart,
    Future<void> Function()? onEnd,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
  }) {
    end = _run(connect, model, newestKnown, choose, onStart, onEnd, onInfo, onDive, onProgress);
  }

  @override
  late final Future<ReadingEnd> end;

  Download? _download;
  bool _stopped = false;

  @override
  void stop() {
    _stopped = true;
    _download?.cancel();
  }

  Future<ReadingEnd> _run(
    Future<(DiveLink, Future<void> Function())> Function() connect,
    int model,
    Map<int, String> newestKnown,
    ChooseDives? choose,
    Future<void> Function()? onStart,
    Future<void> Function()? onEnd,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
  ) async {
    Future<void> quietly(Future<void> Function()? action) async {
      try {
        await action?.call();
      } catch (error) {
        _log('$error');
      }
    }

    await quietly(onStart);
    Future<void> Function()? close;
    try {
      final DiveLink link;
      (link, close) = await connect();
      if (_stopped) return ReadingEnd.stopped;
      // The exact model comes from the computer: the advertised name only tells the family.
      var exactModel = model;
      final download = _download = Download(
        link: link,
        model: model,
        newestKnown: newestKnown,
        choose: choose == null
            ? null
            : (all) async {
                final ids = await choose(all);
                // Choosing nothing is the diver stopping.
                if (ids == null) _stopped = true;
                return ids;
              },
        onLog: _log,
        onInfo: (info) {
          exactModel = info.model;
          onInfo?.call(info);
        },
        onProgress: onProgress,
        onDive: (id, raw) {
          try {
            onDive?.call(parseDive(id, exactModel, raw));
          } catch (error) {
            // One odd dive shouldn't cost the diver all the others.
            _log('dive $id: $error');
          }
        },
      );
      final (status, count) = await download.run();
      _log('finished with status $status after $count dives');
      if (status == statusOk) return ReadingEnd.complete;
      return _stopped ? ReadingEnd.stopped : ReadingEnd.interrupted;
    } catch (error) {
      _log('reading: $error');
      return close == null ? ReadingEnd.couldNotConnect : ReadingEnd.interrupted;
    } finally {
      _download = null;
      await quietly(close);
      await quietly(onEnd);
    }
  }
}
