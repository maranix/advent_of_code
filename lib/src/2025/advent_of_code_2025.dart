import 'package:advent_of_code/src/2025/advent_of_code_day_1.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_2.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_3.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_4.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_5.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_6.dart';
import 'package:advent_of_code/src/2025/advent_of_code_day_7.dart';
import 'package:advent_of_code/src/aoc_day.dart';
import 'package:advent_of_code/src/aoc_year.dart';

final class const AdventOfCode2025({super.useTestInput}) extends AocYear {
  this : super(year: '2025');

  @override
  Map<int, AocDay> get solutions => {
    1: AdventOfCode2025Day1(year: year, useTestInput: useTestInput),
    2: AdventOfCode2025Day2(year: year, useTestInput: useTestInput),
    3: AdventOfCode2025Day3(year: year, useTestInput: useTestInput),
    4: AdventOfCode2025Day4(year: year, useTestInput: useTestInput),
    5: AdventOfCode2025Day5(year: year, useTestInput: useTestInput),
    6: AdventOfCode2025Day6(year: year, useTestInput: useTestInput),
    7: AdventOfCode2025Day7(year: year, useTestInput: useTestInput),
  };
}
