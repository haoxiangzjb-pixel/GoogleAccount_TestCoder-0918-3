-- Package specification for mathematical operations
package Math_Operations is
   
   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate the power of an integer
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
end Math_Operations;