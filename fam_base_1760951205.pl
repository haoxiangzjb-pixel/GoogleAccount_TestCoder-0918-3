% База фактов Prolog о семье
% Родители
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Мужчины
male(tom).
male(bob).
male(jim).

% Женщины
female(pam).
female(liz).
female(ann).
female(pat).

% Удовлетворяет ли X родителем Y
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% Удовлетворяет ли X ребенком Y
child(X, Y) :- parent(Y, X).

% Удовлетворяет ли X братом Y
brother(X, Y) :- parent(Z, X), parent(Z, Y), male(X), X \= Y.

% Удовлетворяет ли X сестрой Y
sister(X, Y) :- parent(Z, X), parent(Z, Y), female(X), X \= Y.

% Удовлетворяет ли X дедушкой Y
grandfather(X, Y) :- parent(Z, Y), parent(X, Z), male(X).
grandmother(X, Y) :- parent(Z, Y), parent(X, Z), female(X).

% Удовлетворяет ли X внуком/внучкой Y
grandchild(X, Y) :- parent(Y, Z), parent(Z, X).