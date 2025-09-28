function result = compute_mean(vec)
    % Функция для вычисления среднего значения вектора
    if isempty(vec)
        error('Input vector is empty');
    end
    result = sum(vec) / length(vec);
end