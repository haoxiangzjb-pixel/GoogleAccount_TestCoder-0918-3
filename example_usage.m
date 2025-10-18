% 示例：使用solve_linear_system函数求解线性方程组

% 示例1: 普通线性方程组
% 2x + 3y = 7
% 4x + y = 9
A1 = [2, 3; 4, 1];
b1 = [7; 9];
x1 = solve_linear_system(A1, b1);
fprintf('示例1解: x = %.2f, y = %.2f\n', x1(1), x1(2));

% 验证解
res1 = A1 * x1 - b1;
fprintf('验证 (A*x - b): [%.2e, %.2e]\n', res1(1), res1(2));

% 示例2: 三元线性方程组
% x + 2y + 3z = 14
% 2x + y + z = 8
% 3x + y + 2z = 11
A2 = [1, 2, 3; 2, 1, 1; 3, 1, 2];
b2 = [14; 8; 11];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例2解: x = %.2f, y = %.2f, z = %.2f\n', x2(1), x2(2), x2(3));

% 验证解
res2 = A2 * x2 - b2;
fprintf('验证 (A*x - b): [%.2e, %.2e, %.2e]\n', res2(1), res2(2), res2(3));