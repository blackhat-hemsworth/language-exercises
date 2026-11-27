module Main where

import System.Environment (getArgs)
import Data.List.Split (splitOn, chunksOf)

splitHalf :: String -> (String, String)
splitHalf s = splitAt (length s `div` 2) s

idSolver :: Int -> Int
idSolver i = if uncurry (==) (splitHalf (show i)) then i else 0

allEqual :: (Eq a) => [a] -> Bool
allEqual [] = False
allEqual (w:ws) = all (== w) ws

splitArb :: String -> Int -> [String]
splitArb s i = if length s `rem` i == 0 then chunksOf i s else []

idSolverWrap :: Int -> Int
idSolverWrap n =  idSolver2 n (length (show n) - 1)

idSolver2 :: Int -> Int -> Int
idSolver2 _ 0 = 0
idSolver2 n i = if allEqual (splitArb (show n) i) then n else idSolver2 n (i-1)

getRange :: String -> [Int]
getRange s =  enumFromTo (read (splitOn "-" s !! 0) :: Int)  (read (splitOn "-" s !! 1) :: Int)

pairSolver :: String -> Int
pairSolver s = sum (map idSolverWrap (getRange s) )

solveLines :: [String] -> Int
solveLines [] = 0
solveLines (l:_) = sum (map pairSolver (splitOn "," l))

main :: IO ()
main = do
  -- Use the first command-line argument as the input path, or default to input.txt.
  args <- getArgs
  let path = case args of
        (p : _) -> p
        [] -> "day02/demo.txt"

  -- readFile gives back the whole file as one String; lines splits it on '\n'.
  contents <- readFile path
  let ls = lines contents

  -- Do something for each line (mapM_ runs an IO action per element).
  -- mapM_ print ls

  -- Or combine all the lines into one answer, which is the usual AoC shape.
  putStrLn ("total: " ++ show (solveLines ls))
