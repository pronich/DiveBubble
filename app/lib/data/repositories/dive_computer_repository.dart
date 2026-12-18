import 'package:dive_computer/dive_computer.dart';

import '../../domain/computer_dives.dart';
import '../services/local_store.dart';
import 'dive_log_repository.dart';

/// Dive computers this diver has loaded from, and how far each has been read.
class DiveComputerRepository {
  DiveComputerRepository({required LocalStore store, required DiveLogRepository diveLog, DiveComputerReader? reader})
    : _store = store,
      _diveLog = diveLog,
      reader = reader ?? createReader();

  /// Replaced in tests and for screenshots, where there is no Bluetooth.
  static DiveComputerReader Function() createReader = ShearwaterReader.new;

  final LocalStore _store;
  final DiveLogRepository _diveLog;
  final DiveComputerReader reader;

  String? get _file => _diveLog.userId != null
      ? 'computers-${_diveLog.userId}'
      : _diveLog.isGuest
      ? 'computers-${DiveLogRepository.guestKey}'
      : null;

  Future<Map<String, dynamic>> _read() async => _file == null ? {} : await _store.read(_file!) ?? {};

  /// When each nearby computer was last loaded, by its Bluetooth id on this phone.
  Future<Map<String, DateTime>> lastLoads() async => {
    for (final c in (await _read()).values.cast<Map<String, dynamic>>())
      c['deviceId'] as String: DateTime.parse(c['loadedAt'] as String).toLocal(),
  };

  /// Where to stop reading, by serial number.
  Future<Map<int, String>> newestKnown() async {
    final saved = await _read();
    final known = newestLoaded(_diveLog.entries);
    saved.forEach((serial, computer) {
      final newest = (computer as Map<String, dynamic>)['newest'] as String?;
      // Saved without one: the first load broke off, so the older dives are still to be read.
      newest == null ? known.remove(int.parse(serial)) : known[int.parse(serial)] = newest;
    });
    return known;
  }

  /// [newest] is the dive to stop at next time; null reads everything again.
  Future<void> remember(FoundComputer computer, int serial, {required String? newest}) async {
    final file = _file;
    if (file == null) return;
    final saved = await _read();
    saved['$serial'] = {
      'deviceId': computer.deviceId,
      'loadedAt': DateTime.now().toUtc().toIso8601String(),
      'newest': ?newest,
    };
    await _store.write(file, saved);
  }
}
