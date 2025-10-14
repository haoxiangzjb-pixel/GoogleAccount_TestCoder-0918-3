function avg = calculate_mean(data_vector)
    % Проверка на пустой вектор
    if isempty(data_vector)
        error('Input vector is empty');
    end
    
    % Вычисление среднего
    avg = sum(data_vector) / length(data_vector);
end
