package Math_Pkg is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with check for division by zero)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power (A raised to the power of B)
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate absolute value
   function Absolute_Value(X : Integer) return Integer;
   
   -- Function to find maximum of two numbers
   function Max(A, B : Integer) return Integer;
   
   -- Function to find minimum of two numbers
   function Min(A, B : Integer) return Integer;
   
   -- Function to calculate factorial
   function Factorial(N : Natural) return Natural;
   
   -- Function to check if a number is prime
   function Is_Prime(N : Positive) return Boolean;
end Math_Pkg;