% Prolog predicate to check if a number is even.
% The predicate is_even(N) succeeds if N is an even number.

is_even(N) :-
    % Check if the remainder of N divided by 2 is zero.
    N mod 2 =:= 0.
