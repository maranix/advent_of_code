import 'dart:collection';

import 'package:advent_of_code/src/aoc_day.dart';

final class const AdventOfCode2026Day2({
  required super.year,
  super.day = 2,
  super.useTestInput,
}) extends AocDay {
  static const _waypoint = {
    'r': 0,
    'o': 1,
    'y': 2,
    'g': 3,
    'b': 4,
    'v': 5,
  };

  int dist(String from, String to) {
    final diff = (_waypoint[to]! - _waypoint[from]!) % 6;
    return diff == 0 ? 6 : diff;
  }

  @override
  Future<String> part1() async {
    final input = await readInput();

    final instructions = Queue<String>.from(input.trim().split(''));

    var curr = 'r';
    var travelled = 0;

    while (instructions.isNotEmpty) {
      final next = instructions.removeFirst();

      travelled += dist(curr, next);
      curr = next;
    }

    return '$travelled';
  }

  @override
  Future<String> part2() async {
    final input = await readInput();

    final colorFreq = <String, int>{
      'r': 0,
      'o': 0,
      'y': 0,
      'g': 0,
      'b': 0,
      'v': 0,
    };

    final instructions = Queue<String>();
    for (final color in input.trim().split('')) {
      colorFreq.update(
        color,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    final maxOrder = ['r', 'v', 'b', 'g', 'y', 'o'];
    for (final color in maxOrder) {
      var repeated = colorFreq[color] ?? 0;

      while (repeated > 0) {
        instructions.addLast(color);
        repeated -= 1;
      }
    }

    var curr = 'r';
    var travelled = 0;
    while (instructions.isNotEmpty) {
      final next = instructions.removeFirst();
      travelled += dist(curr, next);

      curr = next;
    }

    return '$travelled';
  }
}
