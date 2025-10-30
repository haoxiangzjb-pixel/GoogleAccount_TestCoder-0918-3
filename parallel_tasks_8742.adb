with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Tasks_8742 is
   task type Worker_Task;
   type Task_Access is access Worker_Task;
   
   task body Worker_Task is
      Value : Float;
      Rnd : Ada.Numerics.Float_Random.Generator;
   begin
      Reset (Rnd);
      for I in 1..3 loop
         Value := Random (Rnd) * 100.0;
         Put ("Task ");
         Put (Task_Id'Image (Current_Task));
         Put (" - Message ");
         Put (I);
         Put (": Random Value = ");
         Put (Value, 2, 2, 0);
         New_Line;
         
         -- 简短延迟以允许其他任务运行
         delay 0.1;
      end loop;
   end Worker_Task;
   
   -- 创建多个任务实例
   Task1 : aliased Worker_Task;
   Task2 : aliased Worker_Task;
   Task3 : aliased Worker_Task;
   
begin
   Put_Line ("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   Put_Line ("Main task doing other work while child tasks run...");
   
   -- 在实际应用中，主任务可以执行其他操作
   delay 1.0;
   
   Put_Line ("All tasks completed.");
end Parallel_Tasks_8742;