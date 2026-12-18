import 'package:dive_computer/dive_computer.dart';
import 'package:divebubble/domain/computer_dives.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ComputerDive dive(String id, int hour, int minute) =>
      ComputerDive(id: id, start: DateTime(2026, 12, 1, hour, minute), seconds: 2400, maxDepth: 20, gases: [], samples: []);
  DiveLogEntry typed(String id, int hour, int minute) =>
      DiveLogEntry.manual(id: id, draft: DiveDraft(divedAt: DateTime(2026, 12, 1, hour, minute)));

  test('each typed dive is paired with the closest one only', () {
    final found = newComputerDives([dive('b', 11, 20), dive('a', 10, 5)], 7, [typed('x', 10, 30)]);
    expect({for (final d in found) d.dive.id: d.existingId}, {'b': null, 'a': 'x'});
  });

  test('a dive typed in for another time of day stays separate', () {
    expect(newComputerDives([dive('a', 10, 0)], 7, [typed('x', 14, 0)]).single.existingId, isNull);
  });

  test('the same dive already imported from a file is skipped', () {
    final imported = DiveLogEntry.fromComputer(
      ComputerDive(
        id: 'a', start: DateTime(2026, 12, 1, 10, 1), seconds: 2400, maxDepth: 20, gases: [],
        samples: [const ComputerSample(seconds: 10, depth: 2)],
      ),
      id: 'x',
      computerDiveId: 'shearwater:7:a',
    );
    expect(newComputerDives([dive('other', 10, 0)], 8, [imported]), isEmpty);
    expect(newestLoaded([imported]), {7: 'a'});
  });

  test("the same dive from another computer, a few minutes off, is skipped; the next dive isn't", () {
    DiveLogEntry fromFile(int minute, int seconds, double depth) => DiveLogEntry.fromComputer(
      ComputerDive(
        id: 'o$minute', start: DateTime(2026, 12, 1, 10, minute), seconds: seconds, maxDepth: depth, gases: [],
        samples: [const ComputerSample(seconds: 10, depth: 2)],
      ),
      id: 'x$minute',
      computerDiveId: 'oceanic:1:o$minute',
    );
    // The Shearwater dive starts 10:00, 40 min, 20 m.
    expect(newComputerDives([dive('a', 10, 0)], 8, [fromFile(11, 2400, 20.4)]), isEmpty);
    expect(newComputerDives([dive('a', 10, 0)], 8, [fromFile(11, 1200, 20)]), hasLength(1));
    expect(newComputerDives([dive('a', 10, 0)], 8, [fromFile(11, 2400, 9)]), hasLength(1));
  });
}
