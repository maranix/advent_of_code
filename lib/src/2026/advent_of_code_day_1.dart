import 'package:advent_of_code/src/aoc_day.dart';
import 'package:collection/collection.dart';

final class AdventOfCode2026Day1({
  required super.year,
  super.day = 1,
  super.useTestInput,
}) extends AocDay {
  late final Future<Map<int, int>> _crateFrequency = _countCrateFrequency();

  Future<Map<int, int>> _countCrateFrequency() async {
    final freq = <int, int>{};

    for (final line in await readLines()) {
      if (line.isEmpty) continue;

      final crate = int.parse(line);
      freq.update(
        crate,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    return freq;
  }

  int _productOfTopThree(
    Map<int, int> freq, {
    required bool descending,
  }) {
    final comparison = switch (descending) {
      true => (MapEntry<int, int> a, MapEntry<int, int> b) => b.value.compareTo(
        a.value,
      ),
      _ => (MapEntry<int, int> a, MapEntry<int, int> b) => a.value.compareTo(
        b.value,
      ),
    };

    final sorted = freq.entries.sorted(comparison);
    return sorted[0].key * sorted[1].key * sorted[2].key;
  }

  @override
  Future<String> part1() async =>
      '${_productOfTopThree(await _crateFrequency, descending: true)}';

  @override
  Future<String> part2() async =>
      '${_productOfTopThree(await _crateFrequency, descending: false)}';
}
