% Prolog rules to determine grandparent relationship

% parent(X, Y) means X is a parent of Y
parent(john, mary).
parent(mary, ann).
parent(john, tom).
parent(tom, bob).
parent(lisa, sam).
parent(mary, lisa).

% grandparent(X, Y) means X is a grandparent of Y
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).
