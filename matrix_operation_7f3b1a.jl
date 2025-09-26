# 创建一个 3x3 的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

# 打印原始矩阵
println("原始矩阵 A:")
display(A)

# 对矩阵 A 进行转置
A_transposed = transpose(A)

# 或者使用 ' 符号进行转置
# A_transposed = A'

# 打印转置后的矩阵
println("\n转置后的矩阵 A':")
display(A_transposed)