-- 定义一个递归函数来计算列表的长度
myListLength :: [a] -> Int
myListLength [] = 0
myListLength (x:xs) = 1 + myListLength xs

-- 示例用法
main :: IO ()
main = do
    print $ myListLength [1, 2, 3, 4, 5]  -- 输出 5
    print $ myListLength ([] :: [Int])     -- 输出 0
    print $ myListLength "hello"           -- 输出 5 (字符串也是列表)