-- Test program for Math_Operations package
with Ada.Text_IO; use Ada.Text_IO;
with Math_Operations; use Math_Operations;

procedure Test_Math is
begin
   Put_Line("Testing Math_Operations package:");
   Put_Line("Add(5, 3) = " & Integer'Image(Add(5, 3)));
   Put_Line("Subtract(5, 3) = " & Integer'Image(Subtract(5, 3)));
   Put_Line("Multiply(5, 3) = " & Integer'Image(Multiply(5, 3)));
   Put_Line("Divide(5, 3) = " & Float'Image(Divide(5, 3)));
   Put_Line("Power(5, 3) = " & Integer'Image(Power(5, 3)));
   
   -- Test division by zero exception handling
   begin
      Put_Line("Divide(5, 0) = " & Float'Image(Divide(5, 0)));
   exception
      when Constraint_Error =>
         Put_Line("Correctly caught division by zero error");
   end;
   
end Test_Math;