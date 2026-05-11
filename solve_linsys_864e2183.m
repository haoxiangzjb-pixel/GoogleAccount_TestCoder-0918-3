function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1 或 1 x n)
%
% 输出:
%   x - 解向量
%
% 示例:
%   A = [3 2; 1 4];
%   b = [7; 8];
%   x = solve_linear_system(A, b);

    % 输入验证
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵 A 和常数向量 b');
    end
    
    % 检查 A 是否为矩阵
    if ~ismatrix(A) || isempty(A)
        error('A 必须是非空矩阵');
    end
    
    % 检查 A 是否为方阵
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵 A 必须是方阵 (当前大小: %dx%d)', m, n);
    end
    
    % 检查 b 的维度
    if ~isvector(b) && ~(size(b, 1) == n || size(b, 2) == n)
        error('常数向量 b 的维度必须与矩阵 A 匹配');
    end
    
    % 将 b 转换为列向量
    b = b(:);
    
    % 检查矩阵是否接近奇异
    if rcond(A) < 1e-12
        warning('矩阵 A 接近奇异，结果可能不准确');
    end
    
    % 使用反斜杠运算符求解 (MATLAB 最高效的方法)
    x = A \ b;

end
