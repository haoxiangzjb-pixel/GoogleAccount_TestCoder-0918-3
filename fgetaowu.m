function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean of input data
% Input: data - vector or matrix of numbers
% Output: result - mean value

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end