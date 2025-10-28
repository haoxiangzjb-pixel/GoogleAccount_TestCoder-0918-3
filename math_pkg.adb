package body Math_Pkg is
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : constant Integer := (if Base < 0 and Exponent mod 2 = 1 then -Base else abs Base);
      Negative_Base : constant Boolean := (Base < 0 and Exponent mod 2 = 1);
   begin
      for I in 1 .. Exponent loop
         Result := Result * Abs_Base;
      end loop;
      
      if Negative_Base then
         return -Result;
      else
         return Result;
      end if;
   end Power;
   
   function Absolute_Value (A : Integer) return Integer is
   begin
      if A < 0 then
         return -A;
      else
         return A;
      end if;
   end Absolute_Value;
   
   function Max (A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min (A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Factorial (N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
   
   function Is_Prime (N : Natural) return Boolean is
   begin
      if N <= 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3 .. Natural'Last loop
         exit when I * I > N;
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;
end Math_Pkg;