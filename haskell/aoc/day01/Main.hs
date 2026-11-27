module Main where

import System.Environment (getArgs)

-- Pure code: no IO here, just turn one line into a result.
getDir :: String -> (Int -> Int -> Int)
getDir ('R':_) = (+)
getDir _ = (-)

getDist :: String -> Int
getDist [] = 100
getDist (_:cs) = read cs :: Int

turnLock :: String -> Int -> Int
turnLock s i = getDir s i (getDist s) 

inc :: Int -> Int
inc 0 = 1
inc _ = 0

inc2 :: String -> Int -> Int
inc2 s i
  | turnLock s i <= 0 && i /= 0 = 1 + abs (turnLock s i `quot` 100)
  | otherwise = abs (turnLock s i `quot` 100)

solveLines :: [String] -> Int
solveLines ls = lineHelper2 ls 50 0

lineHelper :: [String] -> Int -> Int -> Int
lineHelper [] p i = i + inc p
lineHelper (w:ws) p i = lineHelper ws (turnLock w p `mod` 100) (i + inc p)

lineHelper2 :: [String] -> Int -> Int -> Int
lineHelper2 [] _ i = i
lineHelper2 (w:ws) p i = lineHelper2 ws (turnLock w p `mod` 100) (i + inc2 w p)

main :: IO ()
main = do
  -- Use the first command-line argument as the input path, or default to input.txt.
  args <- getArgs
  let path = case args of
        (p : _) -> p
        [] -> "day01/input.txt"

  -- readFile gives back the whole file as one String; lines splits it on '\n'.
  contents <- readFile path
  let ls = lines contents

  -- Do something for each line (mapM_ runs an IO action per element).
  -- mapM_ print ls

  -- Or combine all the lines into one answer, which is the usual AoC shape.
  putStrLn ("total: " ++ show (solveLines ls))
