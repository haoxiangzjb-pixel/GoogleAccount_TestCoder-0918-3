with Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure tasks_parallel_print_5678 is
   task type Printer_Task;
   
   task body Printer_Task is
      package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
      Gen : Random_Int.Generator;
      My_Id : Integer;
      Delay_Time : Integer;
   begin
      Random_Int.Reset(Gen);
      My_Id := Integer(Printer_Task'Identity); -- Get task identity
      Delay_Time := Random_Int.Random(Gen) mod 4 + 1; -- Random delay between 1-4 seconds
      
      delay Duration(Delay_Time);
      Ada.Text_IO.Put_Line("Hello from parallel task #" & Integer'Image(My_Id));
   end Printer_Task;
   
   -- Create multiple tasks to run in parallel
   T1 : Printer_Task;
   T2 : Printer_Task;
   T3 : Printer_Task;
   T4 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Starting main program...");
   delay 5.0; -- Wait for all tasks to finish
   Ada.Text_IO.Put_Line("All tasks completed.");
end tasks_parallel_print_5678;