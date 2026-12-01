import 'package:advent_of_code/advent_of_code.dart';
import 'package:args/args.dart';

void main(List<String> arguments) async {
  final today = DateTime.now();
  final parser = ArgParser()
    ..addOption('year', abbr: 'y', defaultsTo: '${today.year}')
    ..addOption('day', abbr: 'd', defaultsTo: '${today.day}')
    ..addFlag('test', abbr: 't', defaultsTo: false)
    ..addFlag('part_one', defaultsTo: false)
    ..addFlag('part_two', defaultsTo: false)
    ..addFlag('bench', abbr: 'b', defaultsTo: false);

  final args = parser.parse(arguments);

  final year = args.option('year')!;
  final parsedYear = int.tryParse(year);
  if (parsedYear == null || parsedYear < 2015 || parsedYear > today.year) {
    throw ArgParserException('Invalid year "$year".', [], 'year');
  }

  final rawDay = args.option('day')!;
  final parsedDay = int.tryParse(
    rawDay.startsWith('day') ? rawDay.substring(3) : rawDay,
  );
  if (parsedDay == null || parsedDay < 1 || parsedDay > 25) {
    throw ArgParserException('Invalid day "$rawDay".', [], 'day');
  }

  final useTestInput = args.flag('test');
  final partOne = args.flag('part_one');
  final partTwo = args.flag('part_two');
  final bench = args.flag('bench');

  final advent = switch (year) {
    '2025' => AdventOfCode2025(useTestInput: useTestInput),
    '2026' => AdventOfCode2026(useTestInput: useTestInput),
    _ => throw ArgParserException('Unsupported year "$year".', [], 'year'),
  };

  final watch = bench ? (Stopwatch()..start()) : null;
  final runBoth = !partOne && !partTwo;

  print(
    await advent.run(
      parsedDay,
      part1: runBoth || partOne,
      part2: runBoth || partTwo,
    ),
  );

  if (watch != null) {
    watch.stop();
    print('Took ${watch.elapsedMilliseconds}ms to run');
  }
}
