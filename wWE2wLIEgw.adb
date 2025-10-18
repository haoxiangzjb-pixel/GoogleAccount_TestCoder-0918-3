with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package Random_Count is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Count;
   
   Gen : Random_Count.Generator;

   task type Message_Task;
   task body Message_Task is
      Delay_Time : Integer;
   begin
      -- Generate a random delay to make the execution more interesting
      Delay_Time := Random(Gen) mod 5 + 1;
      delay Duration(Delay_Time);
      Put_Line("Task " & Message_Task'Image(Message_Task'Identity) & " says: Hello from parallel task!");
   end Message_Task;

   -- Create multiple tasks
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Reset(Gen);
   
   Put_Line("Main program started");
   delay 0.1; -- Small delay to ensure tasks start
   
   Put_Line("Main program waiting for tasks to complete");
   
   -- The main program will wait for all tasks to complete automatically
   Put_Line("All tasks completed. Program ending.");
end Parallel_Messages;