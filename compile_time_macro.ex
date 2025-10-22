defmodule CompileTimeMacro do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"
    
    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      node: Node.self(),
      pid: inspect(self())
    }
    
    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # 编译时信息
    # 文件: #{inspect(info.file)}
    # 模块: #{inspect(info.module)}
    # 行号: #{info.line}
    # 时间戳: #{info.timestamp}
    # 节点: #{inspect(info.node)}
    # 进程ID: #{info.pid}
    """)
    
    # 在编译时打印信息
    IO.puts("编译时信息已保存到: #{filename}")
    IO.puts("模块: #{inspect(module)}")
    IO.puts("文件: #{file}")
    IO.puts("行号: #{line}")
    IO.puts("时间戳: #{timestamp}")
    
    # 返回一个简单的值，这样宏可以被正常使用
    quote do
      unquote(Macro.to_string(info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeMacro
  
  # 使用宏
  CompileTimeMacro.print_and_save_compile_info()
  
  def test_function do
    :ok
  end
end