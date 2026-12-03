import 'package:advent_of_code/src/aoc_day.dart';
import 'package:advent_of_code/utils/grid.dart';

enum const ForestTile(final String symbol) {
  tree("#"),
  ground(".");

  factory fromChar(String char) => switch (char) {
    "#" => .tree,
    "." => .ground,
    _ => throw FormatException(
      "Unknown $char, It doesn't represent any Tile in a Grid",
      char,
    ),
  };

  static const all = ForestTile.values;

  @override
  String toString() => symbol;
}

final class const AdventOfCode2026Day3({
  required super.year,
  super.day = 3,
  super.useTestInput,
}) extends AocDay {
  @override
  Future<String> part1() async {
    final input = await readInput();

    final grid = Grid<ForestTile>.parse(input, ForestTile.fromChar);

    var count = 0;
    for (final (start, tile) in grid.entries) {
      if (tile != .tree) continue;

      var cursor = start + GridMoveDirection.right.delta;
      var dist = 1;

      while (grid.inBounds(cursor)) {
        if (grid[cursor] == .tree) {
          final bottomLeft = (row: start.row + dist, col: start.col);
          final bottomRight = (row: start.row + dist, col: start.col + dist);

          if (grid.inBounds(bottomLeft) &&
              grid[bottomLeft] == .tree &&
              grid[bottomRight] == .tree) {
            count += 1;
          }
        }

        cursor += GridMoveDirection.right.delta;
        dist += 1;
      }
    }

    return "$count";
  }

  @override
  Future<String> part2() async {
    return 'TODO: Part 2';
  }
}
