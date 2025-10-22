defmodule ExampleModule do
  require CompilerInfo

  # 使用宏打印编译时信息
  CompilerInfo.print_compile_time_info()

  def hello do
    "Hello from ExampleModule"
  end
end