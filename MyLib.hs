module MyLib (myLength) where

-- | 计算列表长度的递归函数
myLength :: [a] -> Int
myLength [] = 0
myLength (_:xs) = 1 + myLength xs