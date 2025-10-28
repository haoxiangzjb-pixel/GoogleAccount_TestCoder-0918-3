function result = mean_calc_1234(data)
% MEAN_CALC_1234 Calculates the mean value of the input data
% Input: data - a vector or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        result = NaN; % Return NaN for empty input
    else
        result = sum(data(:)) / numel(data); % Calculate mean
    end
end