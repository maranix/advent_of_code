import 'package:advent_of_code/src/aoc_day.dart';

abstract class const AocYear({
  required final String year,
  final bool useTestInput = false,
}) {
  Map<int, AocDay> get solutions;

  Future<String> run(int day, {bool part1 = true, bool part2 = true}) async {
    final solution = solutions[day];
    if (solution == null) {
      throw AocDaySolutionNotFound(year: year, day: day);
    }

    final (p1, p2) = await (
      part1 ? solution.part1() : Future<String?>.value(),
      part2 ? solution.part2() : Future<String?>.value(),
    ).wait;

    final buffer = StringBuffer('Advent Of Code $year, day$day.\n');
    if (p1 != null) buffer.writeln('Part 1: $p1');
    if (p2 != null) buffer.writeln('Part 2: $p2');

    return buffer.toString().trimRight();
  }
}

final class const AocDaySolutionNotFound({
  required final String year,
  required final int day,
}) implements Exception {
  @override
  String toString() =>
      'Advent of Code Solution for Year $year, Day $day not found.';
}
