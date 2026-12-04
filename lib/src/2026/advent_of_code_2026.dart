import 'package:advent_of_code/src/2026/advent_of_code_day_1.dart';
import 'package:advent_of_code/src/2026/advent_of_code_day_2.dart';
import 'package:advent_of_code/src/2026/advent_of_code_day_3.dart';
import 'package:advent_of_code/src/2026/advent_of_code_day_4.dart';
import 'package:advent_of_code/src/aoc_day.dart';
import 'package:advent_of_code/src/aoc_year.dart';

final class const AdventOfCode2026({super.useTestInput}) extends AocYear {
  this : super(year: '2026');

  @override
  Map<int, AocDay> get solutions => {
    1: AdventOfCode2026Day1(year: year, useTestInput: useTestInput),
    2: AdventOfCode2026Day2(year: year, useTestInput: useTestInput),
    3: AdventOfCode2026Day3(year: year, useTestInput: useTestInput),
    4: AdventOfCode2026Day4(year: year, useTestInput: useTestInput),
  };
}
