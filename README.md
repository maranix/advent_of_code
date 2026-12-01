# Advent of Code

Advent of Code solutions written in Dart (`^3.14.0`).

## Usage

Run a solution from the repository root:

```sh
dart run bin/advent_of_code.dart -y 2025 -d 1
```

### CLI Options

| Option | Abbr | Description | Default |
| --- | --- | --- | --- |
| `--year` | `-y` | Puzzle year (`2015`–current year) | Current year |
| `--day` | `-d` | Day number (`1`–`25`, or `day1`–`day25`) | Current day |
| `--test` | `-t` | Use the `.test` sample input file | `false` |
| `--part_one` | | Run only Part 1 | `false` |
| `--part_two` | | Run only Part 2 | `false` |
| `--bench` | `-b` | Print elapsed runtime in milliseconds | `false` |

Examples:

```sh
# Run both parts for 2025 day 1 using sample input with timing
dart run bin/advent_of_code.dart -y 2025 -d 1 -t -b

# Run only Part 1 for 2025 day 5
dart run bin/advent_of_code.dart -y 2025 -d 5 --part_one
```

## Project Structure

* `bin/advent_of_code.dart` — CLI entrypoint
* `lib/src/aoc_day.dart` — `AocDay` base class with input helpers (`readInput`, `readLines`, `streamInput`, `streamLines`)
* `lib/src/aoc_year.dart` — `AocYear` base runner
* `lib/src/2025/` — 2025 solutions (`AdventOfCode2025` and `AdventOfCode2025Day1`–`7`)
* `tests/<year>/day<N>/` — puzzle inputs (`day<N>`) and sample inputs (`day<N>.test`)

## Adding a New Day

1. Create `lib/src/<year>/advent_of_code_day_<N>.dart` extending `AocDay` with `super.day = <N>`.
2. Register the day in `solutions` inside `lib/src/<year>/advent_of_code_<year>.dart`.
3. Add puzzle input at `tests/<year>/day<N>/day<N>` and sample input at `tests/<year>/day<N>/day<N>.test`.
