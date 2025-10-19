% База фактов о семье

% Пол
male(alex).
male(bob).
male(charlie).
male(david).
female(eva).
female(fiona).
female(grace).
female(helen).

% Родительские отношения
parent(alex, bob).
parent(alex, fiona).
parent(eva, bob).
parent(eva, fiona).
parent(bob, david).
parent(bob, grace).
parent(fiona, helen).

% Предикаты для определения родителя, ребенка, бабушки/дедушки и т.д.
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
child(Child, Parent) :- parent(Parent, Child).
son(Child, Parent) :- child(Child, Parent), male(Child).
daughter(Child, Parent) :- child(Child, Parent), female(Child).
grandparent(GP, GC) :- parent(GP, P), parent(P, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Sib, Person) :- sibling(Sib, Person), male(Sib).
sister(Sib, Person) :- sibling(Sib, Person), female(Sib).