function avg = calculate_mean(data)
    % Вычисляет среднее значение массива данных
    if isempty(data)
        avg = NaN; % Возвращаем NaN, если массив пуст
    else
        avg = sum(data(:)) / numel(data); % Вычисляем среднее
    end
end