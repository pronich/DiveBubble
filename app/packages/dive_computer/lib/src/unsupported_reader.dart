import 'models.dart';

class ShearwaterReader implements DiveComputerReader {
  const ShearwaterReader();

  @override
  Stream<FoundComputer> search() => Stream.error(const SearchException(SearchProblem.notSupported));

  @override
  Reading read(
    FoundComputer computer, {
    required Map<int, String> newestKnown,
    void Function(ComputerInfo info)? onInfo,
    void Function(ComputerDive dive)? onDive,
    void Function(double fraction)? onProgress,
    ChooseDives? choose,
  }) => throw UnsupportedError('No Bluetooth here');
}
