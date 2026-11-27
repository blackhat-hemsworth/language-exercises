module Main where

import System.Environment (getArgs)
import Data.List.Extra (dropEnd)

nextDigit :: [Int] -> Int -> Int
nextDigit ds d =  maximum (dropEnd (d - 1) ds)

lineHelper :: [Int] -> Int -> [Int]
lineHelper _ 0 = []
lineHelper hs d = nextDigit hs d : lineHelper (drop 1 (dropWhile (/= nextDigit hs d) hs)) (d-1)

-- NOTE: max of list - rest-of-digits
lineSolver :: [Int] -> Int
lineSolver [] = 0
lineSolver ws = read (concatMap show (lineHelper ws 12)) :: Int

solveLines :: [String] -> Int
solveLines = foldr ((+) . lineSolver . map (\ x -> read [x] :: Int)) 0

main :: IO ()
main = do
  -- Use the first command-line argument as the input path, or default to input.txt.
  args <- getArgs
  let path = case args of
        (p : _) -> p
        [] -> "day03/demo.txt"

  -- readFile gives back the whole file as one String; lines splits it on '\n'.
  contents <- readFile path
  let ls = lines contents

  -- Do something for each line (mapM_ runs an IO action per element).
  -- mapM_ print ls

  -- Or combine all the lines into one answer, which is the usual AoC shape.
  putStrLn ("total: " ++ show (solveLines ls))
-- getValue (maximum (init is)) (maximum (drop 1 (dropWhile (/= maximum (init is)) is)))
