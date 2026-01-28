-module(power).
-export([power/2]).

%% Función recursiva para calcular la potencia de un número
%% power(Base, Exponent) -> Base^Exponent
power(_, 0) ->
    1;
power(Base, Exponent) when Exponent > 0 ->
    Base * power(Base, Exponent - 1).
