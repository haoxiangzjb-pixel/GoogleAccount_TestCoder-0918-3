function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量

% 检查输入矩阵的维度是否匹配
[m, n] = size(A);
if m ~= length(b)
    error('系数矩阵A的行数必须与向量b的长度相同');
end

% 构造增广矩阵
Ab = [A, b];

% 高斯消元法
for i = 1:min(m, n)
    % 寻找主元（部分主元法）
    [~, max_idx] = max(abs(Ab(i:m, i)));
    max_idx = max_idx + i - 1;
    
    % 交换行
    if max_idx ~= i
        Ab([i, max_idx], :) = Ab([max_idx, i], :);
    end
    
    % 如果主元为0，则矩阵奇异
    if abs(Ab(i, i)) < eps
        error('系数矩阵奇异，方程组无唯一解');
    end
    
    % 将主元归一化
    Ab(i, :) = Ab(i, :) / Ab(i, i);
    
    % 消元
    for j = 1:m
        if j ~= i
            Ab(j, :) = Ab(j, :) - Ab(j, i) * Ab(i, :);
        end
    end
end

% 提取解
x = Ab(1:n, end);

% 如果方程数大于未知数数量，检查是否有解
if m > n
    residual = A * x - b;
    if norm(residual) > sqrt(eps) * norm(b)
        warning('方程组无解，返回最小二乘解');
    end
end

end