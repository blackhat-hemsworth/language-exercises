# Advent of Code (Zig)

The toolchain (zig, zls) comes from `../flake.nix` via direnv.

    cd aoc
    zig build day01                    # uses day01/input.txt
    zig build day01 -- day01/test.txt  # use a different input file
    zig build test                     # run the `test` blocks in every day

New day: `cp -r day01 day02`, then add `"day02"` to the `days` list in `build.zig`.
