length' :: [a] -> Int
length' [] = 0
length' (_:xs) = 1 + length' xs

main = print $ length' [1, 2, 3, 4, 5]