import MyLib (listLength)
import System.IO.Unsafe (unsafePerformIO)
import System.Random (randomRIO)

-- | 生成随机文件名
randomFileName :: IO String
randomFileName = do
  randomNum <- randomRIO (1000, 9999) :: IO Int
  return $ "/workspace/length_result_" ++ show randomNum ++ ".txt"

-- | 主函数
main :: IO ()
main = do
  let testList = [1, 2, 3, 4, 5]
  let len = listLength testList
  putStrLn $ "The length of the list " ++ show testList ++ " is " ++ show len ++ "."

  -- 生成随机文件名
  fileName <- randomFileName
  putStrLn $ "Writing result to random file: " ++ fileName

  -- 将结果写入随机命名的文件
  writeFile fileName $ "The length of the list " ++ show testList ++ " is " ++ show len ++ ".\n"

  putStrLn "Done."
