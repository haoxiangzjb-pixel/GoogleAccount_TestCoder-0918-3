with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks_Demo is
   package Random_Task is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Task.Generator;

   -- 定义任务类型
   task type Worker_Task is
      entry Start(ID : in Integer);
   end Worker_Task;

   -- 实现任务
   task body Worker_Task is
      Task_ID : Integer;
      Local_Gen : Random_Task.Generator := Gen;  -- 为每个任务创建本地随机生成器
   begin
      accept Start(ID : in Integer) do
         Task_ID := ID;
      end Start;

      for I in 1..3 loop
         -- 生成一个随机延迟，以演示并行性
         declare
            Delay_Time : constant Integer := Random_Task.Random(Local_Gen) mod 1000;  -- 0-999毫秒
         begin
            delay Duration(Delay_Time) / 1000.0;  -- 转换为秒
         end;

         Put_Line("任务 " & Integer'Image(Task_ID) & " - 消息 " & Integer'Image(I));
      end loop;

      Put_Line("任务 " & Integer'Image(Task_ID) & " 完成");
   end Worker_Task;

   -- 创建任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;

begin
   Random_Task.Reset(Gen);

   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);

   Put_Line("所有任务已启动");
   
   -- 等待所有任务完成
   null;  -- 在实际应用中，可能需要更复杂的同步机制
end Parallel_Tasks_Demo;