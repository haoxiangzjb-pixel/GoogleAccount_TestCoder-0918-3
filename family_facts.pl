% База фактов Prolog о семье
% Родители и дети
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, ekaterina).
parent(maria, alexei).
parent(ivan, olga).
parent(ivan, dmitri).
parent(ekaterina, svetlana).
parent(alexei, andrei).
parent(olga, tatiana).
parent(dmitri, viktor).
parent(dmitri, natalia).

% Пол
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).
female(tatiana).
female(natalia).

male(petr).
male(ivan).
male(alexei).
male(andrei).
male(dmitri).
male(viktor).

% Браки
married(anna, petr).
married(petr, anna).
married(maria, sergei).
married(sergei, maria).
married(ivan, elena).
married(elena, ivan).

% Предикаты для определения родственных связей
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- grandparent(X, Z), female(X).
grandfather(X, Z) :- grandparent(X, Z), male(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).