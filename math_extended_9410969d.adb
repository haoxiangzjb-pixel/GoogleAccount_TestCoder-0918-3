package Math_Package is
   function Square(X : Integer) return Integer;
   function Factorial(N : Integer) return Integer;
end Math_Package;

package body Math_Package is
   function Square(X : Integer) return Integer is
   begin
      return X * X;
   end Square;

   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
end Math_Package;
