-- | Compute the factorial of a non-negative integer.
--   factorial 0 = 1
--   factorial n = n * factorial (n-1) for n > 0
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- Example usage:
-- main = print (factorial 5)  -- Outputs: 120
