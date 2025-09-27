-- 递归计算列表长度的函数
myLength :: [a] -> Int
myLength [] = 0
myLength (x:xs) = 1 + myLength xs

-- 示例用法
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    putStrLn $ "The length of the list is: " ++ show (myLength testList)