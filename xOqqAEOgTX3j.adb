-- Ada package for mathematical operations
-- File: xOqqAEOgTX3j.adb

package Math_Operations is
   -- Function to calculate the sum of two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to calculate the difference of two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to calculate the product of two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to calculate the quotient of two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate the power of a number
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate the square root of a number
   function Square_Root(Value : in Float) return Float;
   
   -- Function to find the absolute value
   function Absolute_Value(Value : in Float) return Float;
end Math_Operations;

-- Package body with implementations
package body Math_Operations is
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer;
   begin
      if Exponent = 0.0 then
         return 1.0;
      end if;
      
      if Exponent = Float(Integer(Exponent)) then  -- Integer exponent
         I := Integer(Exponent);
         if I > 0 then
            for Count in 1..I loop
               Result := Result * Base;
            end loop;
         elsif I < 0 then
            for Count in 1..(-I) loop
               Result := Result * Base;
            end loop;
            Result := 1.0 / Result;
         end if;
      else
         -- For non-integer exponents, we'll use a basic approximation
         -- In a real implementation, you'd use the math library
         raise Program_Error with "Non-integer exponents not implemented";
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      X_New : Float;
      Tolerance : constant Float := 0.000001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         X_New := 0.5 * (X + Value / X);  -- Newton's method
         exit when abs(X_New - X) < Tolerance;
         X := X_New;
      end loop;
      
      return X_New;
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
end Math_Operations;