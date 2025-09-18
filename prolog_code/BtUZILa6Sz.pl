% Predicate to check if a number is even
% is_even(N) succeeds if N is an even number

is_even(N) :- 0 is N mod 2.

% Test cases:
% ?- is_even(4).
% true.
% 
% ?- is_even(5).
% false.
% 
% ?- is_even(0).
% true.
