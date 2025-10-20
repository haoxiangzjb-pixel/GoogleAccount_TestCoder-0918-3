% База фактов о семье на языке Prolog

% Предикаты для обозначения родительских отношений
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, olga).
parent(maria, alexei).
parent(ivan, nina).
parent(ivan, dmitri).
parent(olga, svetlana).
parent(alexei, andrei).
parent(dmitri, ekaterina).
parent(dmitri, sergei).

% Предикаты для обозначения пола
male(petr).
male(ivan).
male(alexei).
male(dmitri).
male(andrei).
male(sergei).

female(anna).
female(maria).
female(olga).
female(nina).
female(sveta).
female(ekaterina).

% Предикаты для обозначения брачных отношений
married(anna, petr).
married(petr, anna).
married(maria, alexei).
married(alexei, maria).
married(ivan, nina).
married(nina, ivan).
married(olga, andrei).
married(andrei, olga).

% Правила для определения отношений
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).