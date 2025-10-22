with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Task is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Task;
   
   seed : Generator;

   task type Worker_Task;
   task body Worker_Task is
      task_id : Integer;
      delay_time : Duration;
   begin
      task_id := Integer(Worker_Task'Identity);
      delay_time := Duration(Random(seed) mod 5) + 1.0; -- Random delay between 1-5 seconds
      
      delay delay_time;
      
      Put_Line("Task " & Integer'Image(task_id) & " is printing a message!");
      
      delay delay_time/2.0; -- Additional small delay
      
      Put_Line("Task " & Integer'Image(task_id) & " completed its work.");
   end Worker_Task;

   -- Create multiple tasks
   task1 : Worker_Task;
   task2 : Worker_Task;
   task3 : Worker_Task;
   task4 : Worker_Task;
   task5 : Worker_Task;

begin
   Put_Line("Main program started, tasks are running in parallel...");
   
   -- Wait for all tasks to complete
   delay 10.0;
   
   Put_Line("All tasks completed, main program ending.");
end Parallel_Tasks;