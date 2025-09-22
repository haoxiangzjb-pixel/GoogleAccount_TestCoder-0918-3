function avg = mean_func_T1znjvrE(vector)
% mean_func_T1znjvrE Вычисляет среднее значение элементов вектора.
%   AVG = mean_func_T1znjvrE(VECTOR) возвращает среднее арифметическое 
%   значений элементов входного вектора VECTOR.
%
%   Пример:
%       x = [1 2 3 4 5];
%       average = mean_func_T1znjvrE(x);
%       % average равно 3

    % Проверяем, что входной аргумент является вектором
    if ~isvector(vector)
        error('Входной аргумент должен быть вектором.');
    end
    
    % Вычисляем сумму всех элементов
    sum_elements = sum(vector(:));
    
    % Получаем общее количество элементов
    num_elements = numel(vector);
    
    % Вычисляем среднее значение
    avg = sum_elements / num_elements;
end