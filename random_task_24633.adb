with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure Parallel_Print is
   task type Printer_Task;
   type Task_Access is access Printer_Task;

   task body Printer_Task is
      Task_Id : Integer;
      Start_Time : Ada.Calendar.Time;
   begin
      Task_Id := Printer_Task'Identity;
      Start_Time := Ada.Calendar.Time_Of(1, 1, 1); -- Initialize to avoid warning
      
      -- Each task will print a unique message
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Task_Id) & " printing message " & Integer'Image(I));
         Ada.Delay.Delay_For(Ada.Duration(0.2)); -- Small delay to allow other tasks to run
      end loop;
   end Printer_Task;

   -- Create multiple tasks
   T1 : aliased Printer_Task;
   T2 : aliased Printer_Task;
   T3 : aliased Printer_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel printing tasks...");
   -- Tasks will execute concurrently
   Ada.Delay.Delay_For(Ada.Duration(2.0)); -- Wait for tasks to complete
   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Print;