module Main where

import System.Environment (getArgs)
import Data.List (sortOn)
import qualified Data.Map as Map
import Data.Ord

sortMapByValueDesc :: Ord v => Map.Map k v -> [(k, v)]
sortMapByValueDesc = sortOn (Down . snd) . Map.toList
sortMapByValueAsc :: Ord v => Map.Map k v -> [(k, v)]
sortMapByValueAsc = sortOn snd . Map.toList

lineHelper :: [Int] -> Map.Map Int Int -> Int
lineHelper [] m = foldr (*) 1 (take 3 (map fst (sortMapByValueAsc m)))
lineHelper (w:ws) m = case Map.lookup w m of
  Nothing -> lineHelper ws (Map.insert w 1 m)
  Just n  -> lineHelper ws (Map.insert w (n+1) m)

solveLines :: [String] -> Int
solveLines ls = lineHelper [read l :: Int | l <- ls] Map.empty

main :: IO ()
main = do
  args <- getArgs
  let path = case args of
        (p : _) -> p
        [] -> "2026/day01/input.txt"
  contents <- readFile path
  let ls = lines contents

  putStrLn ("total: " ++ show (solveLines ls))
