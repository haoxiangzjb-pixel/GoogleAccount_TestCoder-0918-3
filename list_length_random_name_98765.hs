-- 定义一个递归函数来计算列表的长度
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- 主函数用于测试
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    putStrLn $ "The length of the list " ++ show testList ++ " is: " ++ show (listLength testList)