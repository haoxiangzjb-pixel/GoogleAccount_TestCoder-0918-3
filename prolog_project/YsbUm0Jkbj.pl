% Predicate to check if a number is even
% even_number(X) succeeds if X is an even number

even_number(X) :- 0 is X mod 2.

% Test cases:
% ?- even_number(4).
% true.
% 
% ?- even_number(7).
% false.
