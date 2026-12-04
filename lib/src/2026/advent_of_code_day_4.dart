import 'package:advent_of_code/src/aoc_day.dart';

final class const AdventOfCode2026Day4({
  required super.year,
  super.day = 4,
  super.useTestInput,
}) extends AocDay {
  int minCost(String line) {
    for (var len = 1; len <= line.length; len++) {
      final bucket = List<String?>.filled(len, null);
      var valid = true;

      for (var i = 0; i < line.length; i++) {
        final char = line[i];
        if (char == '?') continue;

        final slot = i % len;

        if (bucket[slot] == null) {
          bucket[slot] = char;
        } else if (bucket[slot] != char) {
          valid = false;
          break;
        }
      }

      if (valid) {
        return len;
      }
    }

    return line.length;
  }

  @override
  Future<String> part1() async {
    final lines = await readLines();

    final totalCost = lines.fold(0, (prev, next) => prev + minCost(next));

    return '$totalCost';
  }

  @override
  Future<String> part2() async {
    final lines = await readLines();

    final cost = minCost(lines.map((l) => l.trim()).join(''));

    return '$cost';
  }
}
