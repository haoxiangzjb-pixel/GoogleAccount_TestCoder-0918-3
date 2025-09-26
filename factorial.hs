factorial :: Integer -> Integer
factorial 0 = 1
factorial n | n > 0 = n * factorial (n - 1)
            | otherwise = error "Factorial is not defined for negative numbers."

