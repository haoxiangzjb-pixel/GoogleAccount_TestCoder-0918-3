function avg = computeAverage(values)
% computeAverage calculates the average of the input array.
%   avg = computeAverage(values) returns the mean of the elements in values.
%
%   Input:
%       values - A numeric array
%   Output:
%       avg - The average (mean) of the elements in values
%
%   Example:
%       avg = computeAverage([1, 2, 3, 4, 5])
%       avg = 3

    if isempty(values)
        error('Input array is empty');
    end
    
    avg = sum(values(:)) / numel(values);
end