function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

% 检查输入参数
if nargin ~= 2
    error('需要两个输入参数：系数矩阵A和常数向量b');
end

% 检查矩阵维度是否匹配
[rows_A, cols_A] = size(A);
if rows_A ~= length(b)
    error('系数矩阵A的行数必须与常数向量b的长度相同');
end

% 检查矩阵是否为方阵（对于唯一解的情况）
if cols_A ~= rows_A
    warning('系数矩阵不是方阵，可能无解或有无穷多解');
end

% 检查矩阵的秩以确定解的存在性和唯一性
rank_A = rank(A);
rank_Ab = rank([A, b]);

if rank_A ~= rank_Ab
    error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
elseif rank_A < cols_A
    warning('方程组有无穷多解，返回一个特解');
end

% 使用左除运算符求解线性方程组
% 这是MATLAB中求解线性方程组最常用且数值稳定的方法
x = A \ b;

% 显示结果信息
fprintf('线性方程组 Ax = b 的解为:\n');
disp(x);

% 验证解的正确性
residual = A * x - b;
fprintf('解的残差 (A*x - b) 的范数: %e\n', norm(residual));

end

% 示例用法
function demo()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 三元线性方程组
    % 2x + y - z = 8
    % -3x - y + 2z = -11
    % -2x + y + 2z = -3
    A1 = [2, 1, -1; -3, -1, 2; -2, 1, 2];
    b1 = [8; -11; -3];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵 A = \n');
    disp(A1);
    fprintf('常数向量 b = \n');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2; 1, -1];
    b2 = [7; 1];
    
    fprintf('\n示例2:\n');
    fprintf('系数矩阵 A = \n');
    disp(A2);
    fprintf('常数向量 b = \n');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
end