function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
%
% 输出:
%   x - 方程组的解向量
%   info - 求解信息结构体
%     info.success - 逻辑值，表示是否成功求解
%     info.message - 求解状态信息
%     info.rank - 矩阵A的秩
%     info.condition_number - 矩阵A的条件数

    % 初始化info结构体
    info.success = false;
    info.message = '';
    info.rank = rank(A);
    info.condition_number = cond(A);
    
    % 检查输入矩阵和向量的维度是否匹配
    [m, n] = size(A);
    if m ~= n
        info.message = '系数矩阵A必须是方阵';
        x = [];
        return;
    end
    
    if length(b) ~= n
        info.message = '常数向量b的长度必须与矩阵A的行数相同';
        x = [];
        return;
    end
    
    % 检查矩阵是否奇异或接近奇异
    if info.condition_number > 1e12
        info.message = '矩阵A条件数过大，可能奇异或接近奇异，解可能不准确';
        % 尝试使用伪逆求解
        x = pinv(A) * b;
        info.success = true;
    elseif det(A) == 0
        info.message = '矩阵A是奇异的，方程组无唯一解';
        x = [];
        return;
    else
        % 使用高斯消元法求解（MATLAB的反斜杠操作符）
        x = A \ b;
        info.success = true;
        info.message = '方程组成功求解';
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        info.message = [info.message, ', 但解的精度较低，残差为: ', num2str(residual)];
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 简单的3x3系统
    fprintf('\n示例1: 3x3线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [2; 5; 1];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('系数矩阵A1:\n');
    disp(A1);
    fprintf('常数向量b1:\n');
    disp(b1');
    if info1.success
        fprintf('解向量x1:\n');
        disp(x1');
        fprintf('验证 A1*x1:\n');
        disp((A1*x1)');
    else
        fprintf('求解失败: %s\n', info1.message);
    end
    
    % 示例2: 包含错误的系统（奇异矩阵）
    fprintf('\n示例2: 奇异矩阵系统\n');
    A2 = [1, 2, 3; 
          2, 4, 6; 
          1, 1, 1];
    b2 = [1; 2; 1];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('系数矩阵A2:\n');
    disp(A2);
    fprintf('常数向量b2:\n');
    disp(b2');
    if info2.success
        fprintf('解向量x2:\n');
        disp(x2');
    else
        fprintf('求解失败: %s\n', info2.message);
    end
end