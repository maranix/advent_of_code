typedef GridCoord = ({int row, int col});

extension GridCoordX on GridCoord {
  GridCoord operator +(GridCoord other) =>
      (row: row + other.row, col: col + other.col);
  GridCoord operator -(GridCoord other) =>
      (row: row - other.row, col: col - other.col);
}

enum const GridMoveDirection(final GridCoord delta) {
  up((row: -1, col: 0)),
  down((row: 1, col: 0)),
  left((row: 0, col: -1)),
  right((row: 0, col: 1)),
  upLeft((row: -1, col: -1)),
  upRight((row: -1, col: 1)),
  downLeft((row: 1, col: -1)),
  downRight((row: 1, col: 1));

  static const cardinal = [up, down, left, right];
  static const all = GridMoveDirection.values;
}

final class const Grid<T>._(
  final List<List<T>> _cells,
  final int _rows,
  final int _cols,
) {
  factory parse(String input, T Function(String) mapper) {
    final lines = input.trim().split('\n');

    final rows = lines.length;
    final cols = lines[0].length;

    return ._(
      [
        for (final line in lines)
          [
            for (final char in line.trim().split('')) mapper(char),
          ],
      ],
      rows,
      cols,
    );
  }

  factory from(List<List<T>> cells) {
    final rows = cells.length;
    final cols = cells[0].length;

    return ._(
      cells,
      rows,
      cols,
    );
  }

  T operator [](GridCoord c) => _cells[c.row][c.col];
  void operator []=(GridCoord c, T value) => _cells[c.row][c.col] = value;

  Iterable<(GridCoord, T)> get entries sync* {
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        yield ((row: r, col: c), _cells[r][c]);
      }
    }
  }

  bool inBounds(GridCoord c) =>
      (c.row >= 0 && c.row < _rows) && (c.col >= 0 && c.col < _cols);

  T get(GridCoord c) {
    if (!inBounds(c)) {
      throw RangeError(
        '$c is out of bounds, these coordinates do not exist in current grid of ${_rows}x$_cols size.',
      );
    }

    return _cells[c.row][c.col];
  }

  T? getOrNull(GridCoord c) {
    if (!inBounds(c)) return null;
    return _cells[c.row][c.col];
  }

  Iterable<GridCoord> neighbours(
    GridCoord cell, {
    List<GridMoveDirection> dirs = GridMoveDirection.cardinal,
  }) sync* {
    for (final dir in dirs) {
      final next = cell + dir.delta;
      if (inBounds(next)) yield next;
    }
  }

  @override
  String toString() => _cells.map((row) => row.join('')).join('\n');
}
