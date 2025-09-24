# 创建一个 3x3 的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)
println() # 打印一个空行

# 对矩阵进行转置
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
display(transposed_matrix)
println() # 打印一个空行
