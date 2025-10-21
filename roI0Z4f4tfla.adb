package body Math_Pkg is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : Integer := Base;
   begin
      if Exponent = 0 then
         return 1;
      end if;
      
      if Base < 0 and (Exponent mod 2 = 1) then
         Abs_Base := -Base;
         for I in 1..Exponent loop
            Result := Result * Abs_Base;
         end loop;
         return -Result;
      else
         Abs_Base := abs Base;
         for I in 1..Exponent loop
            Result := Result * Abs_Base;
         end loop;
         return Result;
      end if;
   end Power;
   
   function Absolute_Value(X : Integer) return Integer is
   begin
      return abs X;
   end Absolute_Value;
   
   function Max(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
   
   function Is_Prime(N : Positive) return Boolean is
      function Sqrt(X : Float) return Float is
         Guess : Float := X;
         Tolerance : constant Float := 0.0001;
      begin
         loop
            if abs(Guess * Guess - X) < Tolerance then
               return Guess;
            end if;
            Guess := (Guess + X / Guess) / 2.0;
         end loop;
      end Sqrt;
   begin
      if N = 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3..Positive(Sqrt(Float(N))) loop
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;
   
end Math_Pkg;