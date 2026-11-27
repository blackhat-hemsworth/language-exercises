# Advent of Code (Haskell)

The toolchain (GHC, HLS, cabal) comes from `../flake.nix` via direnv.

    cd aoc
    cabal run day01                    # uses day01/input.txt
    cabal run day01 -- day01/test.txt  # use a different input file
    cabal repl day01                   # GHCi with the day loaded (:r to reload)

New day: `cp -r day01 day02`, then add an `executable day02` stanza to `aoc.cabal`.
