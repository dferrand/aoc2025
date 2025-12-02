# Advent of Code 2025 in RPGLE on IBM i

This repository contains my solutions for the Advent of Code 2025 programming challenges, implemented in RPGLE and designed to run on IBM i systems. Each day's challenge is encapsulated in its own program, following the structure and conventions of RPGLE development.

See [Advent of Code](https://adventofcode.com/) for more information about the event and challenges.

## Building and Running the Programs

The programs can be built using [TOBi](https://github.com/IBM/ibmi-bob) (formerly known as BOB).

```makei b -e lib1=YOURLIB```

Replace `YOURLIB` with the library where you want the programs to be compiled.

To run a specific day's program, use the following command:

```CALL YOURLIB/AOC25DDN```

Replace `DD` with the day number (e.g., `01` for Day 1, `12` for Day 12) and N with the part number (e.g., `1` for Part 1, `2` for Part 2).

You must first change the current working directory (with the ```CD``` command) to the project root before running the above commands.