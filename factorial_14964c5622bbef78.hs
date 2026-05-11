-- Factorial function in Haskell
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- Example usage:
-- main = print (factorial 5)
