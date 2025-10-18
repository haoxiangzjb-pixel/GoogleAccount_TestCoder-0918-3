% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(анна, андрей).
parent(анна, екатерина).
parent(сергей, михаил).
parent(ольга, миша).

% Супружеские отношения
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, анна).
spouse(анна, пётр).
spouse(сергей, татьяна).
spouse(татьяна, сергей).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- male(GF), grandparent(GF, GC).
grandmother(GM, GC) :- female(GM), grandparent(GM, GC).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).