-- | Function to merge two lists by concatenating them.
mergeLists :: [a] -> [a] -> [a]
mergeLists list1 list2 = list1 ++ list2

-- Example usage:
-- main = print (mergeLists [1, 2, 3] [4, 5, 6])