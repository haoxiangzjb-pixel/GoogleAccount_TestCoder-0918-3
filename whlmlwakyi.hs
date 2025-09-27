-- Функция для объединения двух списков
concatenateLists :: [a] -> [a] -> [a]
concatenateLists = (++)

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    let result = concatenateLists list1 list2
    print result  -- Выведет: [1,2,3,4,5,6]

    let list3 = "Hello, "
    let list4 = "World!"
    let result2 = concatenateLists list3 list4
    putStrLn result2  -- Выведет: Hello, World!