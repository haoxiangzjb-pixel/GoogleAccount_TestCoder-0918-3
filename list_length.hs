-- 定义一个递归函数来计算列表的长度
listLength :: [a] -> Int
listLength [] = 0          -- 基本情况：空列表的长度为0
listLength (x:xs) = 1 + listLength xs  -- 递归情况：当前元素计为1，加上剩余列表的长度

-- 主函数用于测试
main :: IO ()
main = do
    print $ listLength [1, 2, 3, 4, 5]  -- 输出 5
    print $ listLength ([] :: [Int])     -- 输出 0
    print $ listLength ['a', 'b', 'c']  -- 输出 3
