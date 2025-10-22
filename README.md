# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_info_macro.ex` - 包含宏定义的模块
- `example_usage.ex` - 演示如何使用宏的示例

## 宏功能

`CompilerInfo.print_compile_time_info()` 宏会：

1. 收集编译时信息，包括：
   - 编译时间
   - 当前模块信息
   - 文件路径
   - 行号
   - 节点信息
   - Elixir版本
   - OTP版本

2. 在编译时打印这些信息到控制台

3. 将信息保存到随机命名的 `.ex` 文件中（格式：`compile_info_xxxxxxxx.ex`）

## 使用方法

1. 在你的模块中引入宏：
   ```elixir
   defmodule YourModule do
     require CompilerInfo
   
     # 在编译时调用宏
     CompilerInfo.print_compile_time_info()
   
     # 你的其他代码...
   end
   ```

2. 编译模块：
   ```bash
   elixirc compiler_info_macro.ex your_module.ex
   ```

## 注意事项

- 需要安装Elixir环境才能使用
- 宏会在每次编译时生成一个新的随机命名文件
- 生成的文件包含完整的编译时信息