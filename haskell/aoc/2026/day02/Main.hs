module Main where

import System.Environment (getArgs)
import Data.List (delete)

-- part1
-- | solves puzzle
-- 
-- >>> lineHelper "roygbv" (cycle "roygbv")
-- 11
-- 
-- >>> lineHelper "obbvb" (cycle "roygbv")
-- 16
-- 
-- >>> lineHelper "vbgyor" (cycle "roygbv")
-- 30
--
-- >>> lineHelper "vvvvvv" (cycle "roygbv")
-- 35
lineHelper :: String -> String -> Int
lineHelper [] _ = 0
lineHelper (c:cs) s = sub c s + lineHelper cs (drop (sub c s) s)

-- part 2
--
-- | solves puzzle
--
-- 
-- >>> lineHelper2 "rybryb" (cycle "roygbv")
-- 32
-- 
-- >>> lineHelper2 "roygbvroygbvroygbv" (cycle "roygbv")
-- 103
getC :: String -> String -> Char
getC _ [] = 'X'
getC input (c:cs) = if c `elem` input then c else getC input cs

lineHelper2 :: String -> String -> Int
lineHelper2 [] _ = 0
lineHelper2 input str = _h input str (getC input ((reverse . take 6 . drop 1) str))
  where _h i s c = sub c s + lineHelper2 (delete c i) (drop (sub c s) s)


sub :: Char -> String -> Int
sub _ []    = -1
sub c (_:s) = length (takeWhile (/= c) s) + 1

solveLines :: [String] -> Int
solveLines [] = -1
solveLines (l:_) = lineHelper2 l (cycle "roygbv")

main :: IO ()
main = do
  args <- getArgs
  let path = case args of
        (p : _) -> p
        [] -> "2026/day02/input.txt"
  contents <- readFile path
  let ls = lines contents

  putStrLn ("total: " ++ show (solveLines ls))
