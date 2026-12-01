import 'dart:convert' show LineSplitter, utf8;
import 'dart:io';

import 'package:path/path.dart' as p;

abstract class const AocDay({
  required final String year,
  required final int day,
  final bool useTestInput = false,
}) {
  Future<String> part1();

  Future<String> part2();

  File get inputFile {
    final dayName = 'day$day';
    final fileName = useTestInput ? '$dayName.test' : dayName;
    return File(
      p.join(Directory.current.path, 'tests', year, dayName, fileName),
    );
  }

  Stream<List<int>> streamInput() => inputFile.openRead();

  Stream<String> streamLines() =>
      streamInput().transform(utf8.decoder).transform(const LineSplitter());

  Future<String> readInput() => inputFile.readAsString();

  Future<List<String>> readLines() => inputFile.readAsLines();
}
