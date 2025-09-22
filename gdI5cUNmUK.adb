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

-- Package body with implementations
package body Math_Operations is
   
   -- Function to add two integers
   function Add(X, Y : Integer) return Integer is
   begin
      return X + Y;
   end Add;
   
   -- Function to subtract two integers
   function Subtract(X, Y : Integer) return Integer is
   begin
      return X - Y;
   end Subtract;
   
   -- Function to multiply two integers
   function Multiply(X, Y : Integer) return Integer is
   begin
      return X * Y;
   end Multiply;
   
   -- Function to divide two integers
   function Divide(X, Y : Integer) return Float is
   begin
      if Y = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(X) / Float(Y);
   end Divide;
   
   -- Function to calculate the power of an integer
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
   
end Math_Operations;