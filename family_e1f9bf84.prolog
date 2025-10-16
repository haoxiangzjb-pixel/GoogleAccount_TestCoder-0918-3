% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(семён).
male(антон).
male(владимир).
male(фёдор).

% Женщины
female(мария).
female(анна).
female(дарья).
female(екатерина).
female(ольга).
female(татьяна).

% Родители и дети
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).

% Петр и Анна - родители Семёна
parent(пётр, семён).
parent(анна, семён).

% Петр и Анна - родители Дарьи
parent(пётр, дарья).
parent(анна, дарья).

% Семён и Екатерина - родители Владимира
parent(семён, владимир).
parent(екатерина, владимир).

% Антон и Ольга - родители Татьяны
parent(антон, татьяна).
parent(ольга, татьяна).

% Браки
married(иван, мария).
married(пётр, анна).
married(семён, екатерина).
married(антон, ольга).

% Правила для определения родственных связей
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- male(GF), grandparent(GF, GC).
grandmother(GM, GC) :- female(GM), grandparent(GM, GC).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Sibling, X) :- male(Sibling), sibling(Sibling, X).
sister(Sibling, X) :- female(Sibling), sibling(Sibling, X).