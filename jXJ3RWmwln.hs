-- Haskell functions to merge two lists

-- Simple implementation using built-in operator
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Custom recursive implementation
mergeLists' :: [a] -> [a] -> [a]
mergeLists' [] ys = ys
mergeLists' (x:xs) ys = x : mergeLists' xs ys

-- Example usage:
-- mergeLists [1,2,3] [4,5,6] returns [1,2,3,4,5,6]
-- mergeLists' ["a","b"] ["c","d"] returns ["a","b","c","d"]