function mean_val = calculate_mean(vec)
    % Вычисляет среднее значение элементов вектора
    if isempty(vec)
        mean_val = NaN; % Возвращаем NaN для пустого вектора
        return;
    end
    
    mean_val = sum(vec) / length(vec);
end