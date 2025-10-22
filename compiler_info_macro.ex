defmodule CompilerInfo do
  @moduledoc """
  提供一个宏来打印编译时信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳作为编译时间信息
    compile_time = DateTime.utc_now()
    file_name = generate_random_filename()
    
    # 获取当前文件和行号信息
    env = __CALLER__
    module_info = env.module
    file_info = env.file
    line_info = env.line

    # 创建要保存的信息
    info = %{
      compile_time: compile_time,
      file: file_info,
      module: module_info,
      line: line_info,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # 将信息保存到随机命名的文件
    save_info_to_file(info, file_name)

    # 在编译时打印信息
    quote do
      info = unquote(Macro.escape(info))
      IO.puts("=== 编译时信息 ===")
      IO.puts("编译时间: \#{info[:compile_time]}")
      IO.puts("模块: \#{inspect(info[:module])}")
      IO.puts("文件: \#{info[:file]}")
      IO.puts("行号: \#{info[:line]}")
      IO.puts("节点: \#{info[:node]}")
      IO.puts("Elixir版本: \#{info[:elixir_version]}")
      IO.puts("OTP版本: \#{info[:otp_version]}")
      IO.puts("信息已保存到: #{file_name}")
      IO.puts("==================")
    end
  end

  defp generate_random_filename do
    # 生成随机文件名
    random_part = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    "compile_info_#{random_part}.ex"
  end

  defp save_info_to_file(info, file_name) do
    # 构建文件内容
    content = """
    # 编译时信息
    # 生成时间: #{info.compile_time}

    %{
      compile_time: #{inspect(info.compile_time)},
      file: #{inspect(info.file)},
      module: #{inspect(info.module)},
      line: #{info.line},
      node: #{inspect(info.node)},
      elixir_version: #{inspect(info.elixir_version)},
      otp_version: #{inspect(info.otp_version)}
    }
    """

    # 写入文件
    File.write!(file_name, content)
    IO.puts("编译时信息已保存到: #{file_name}")
  end
end