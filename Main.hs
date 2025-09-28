-- This module imports the factorial function and provides a main function to demonstrate it.
module Main where

-- Import the factorial function from the Factorial module
import Factorial (factorial)

-- The main function demonstrates the factorial function.
main :: IO ()
main = do
    putStrLn "The factorial of 5 is:"
    print (factorial 5)
    putStrLn "The factorial of 0 is:"
    print (factorial 0)
    putStrLn "The factorial of 10 is:"
    print (factorial 10)