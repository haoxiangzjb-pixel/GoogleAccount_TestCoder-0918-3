-- Package specification for mathematical operations
package Math_Operations is
   
   -- Function to add two integers
   function Add(X, Y : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(X, Y : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(X, Y : Integer) return Integer;
   
   -- Function to divide two integers
   function Divide(X, Y : Integer) return Float;
   
   -- Function to calculate the power of an integer
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
end Math_Operations;