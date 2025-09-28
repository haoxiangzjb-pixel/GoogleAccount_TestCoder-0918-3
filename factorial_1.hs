-- Function to compute the factorial of a number
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- Example usage
main :: IO ()
main = do
    print $ factorial 5  -- Output: 120
    print $ factorial 0  -- Output: 1