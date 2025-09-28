using Dates

# 创建一个 3x3 的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 对矩阵 A 进行转置
A_transposed = A'

println("\n转置后的矩阵 A':")
display(A_transposed)

# 将结果保存到一个随机命名的文件中
# 使用当前时间戳作为文件名的一部分以确保唯一性
filename = "result_" * string(Dates.now()) * ".jl"
# 由于文件名中可能包含非法字符（如 ':', ' '），需要替换它们
filename = replace(filename, ":" => "_", " " => "_", "." => "_")

# 将结果写入文件
open(filename, "w") do f
    write(f, "# Result of matrix creation and transposition\n")
    write(f, "original_matrix = $(repr(A))\n")
    write(f, "transposed_matrix = $(repr(A_transposed))\n")
end

println("\n结果已保存到文件: ", filename)