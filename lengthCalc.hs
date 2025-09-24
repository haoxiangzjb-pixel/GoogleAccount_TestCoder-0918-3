-- | Recursively calculates the length of a list.
myLength :: [a] -> Int
myLength [] = 0
myLength (x:xs) = 1 + myLength xs

-- Example usage:
-- myLength [1, 2, 3, 4, 5]  -- Result: 5
-- myLength "hello"           -- Result: 5
-- myLength []               -- Result: 0
