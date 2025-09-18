-- Test program for Math_Operations package
with Ada.Text_IO; use Ada.Text_IO;
with Math_Operations; use Math_Operations;

procedure Test_Math is
   Result : Integer;
   FResult : Float;
begin
   -- Test addition
   Result := Add(5, 3);
   Put_Line("5 + 3 = " & Integer'Image(Result));
   
   -- Test subtraction
   Result := Subtract(10, 4);
   Put_Line("10 - 4 = " & Integer'Image(Result));
   
   -- Test multiplication
   Result := Multiply(6, 7);
   Put_Line("6 * 7 = " & Integer'Image(Result));
   
   -- Test division
   FResult := Divide(15, 3);
   Put_Line("15 / 3 = " & Float'Image(FResult));
   
   -- Test power
   Result := Power(2, 3);
   Put_Line("2 ** 3 = " & Integer'Image(Result));
   
exception
   when others =>
      Put_Line("An error occurred during calculation.");
end Test_Math;