with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure ParallelMessageTask is

   task type Message_Task (ID : Integer);
   
   task body Message_Task is
      Start_Time : Ada.Calendar.Time;
      End_Time   : Ada.Calendar.Time;
   begin
      Start_Time := Ada.Calendar.Time;
      Ada.Text_IO.Put_Line("Task" & Integer'Image(ID) & " starting...");
      
      -- 模拟一些工作
      Ada.Delay.Delay_For(Ada.Duration(Float(ID) * 0.5));
      
      Ada.Text_IO.Put_Line("Task" & Integer'Image(ID) & " completed after" & 
                           Integer'Image(ID) & " seconds of simulated work.");
      
      End_Time := Ada.Calendar.Time;
      Ada.Text_IO.Put_Line("Task" & Integer'Image(ID) & " execution time: " &
                           Ada.Float_IO.Image(Ada.Calendar."-"(End_Time, Start_Time)) & " seconds");
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);
   Task4 : Message_Task(4);
   Task5 : Message_Task(5);

begin
   Ada.Text_IO.Put_Line("Main procedure waiting for tasks to complete...");
   
   -- 等待所有任务完成
   null; -- 任务会在完成时自动结束
   
   Ada.Text_IO.Put_Line("All tasks completed. Program finished.");
end ParallelMessageTask;