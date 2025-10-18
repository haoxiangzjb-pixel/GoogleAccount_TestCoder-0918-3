function avg = calculateMean(data)
    % This function calculates the mean of the input data
    if isempty(data)
        error('Input data is empty');
    end
    avg = sum(data(:)) / numel(data);
end
