% База фактов Prolog о семье

% Предикаты: parent(Родитель, Ребенок), male(Имя), female(Имя)
% Отношения: father, mother, son, daughter, sibling, grandparent, uncle, aunt

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).

% Женщины
female(anna).
female(beth).
female(diana).
female(eva).

% Родители
parent(alex, bob).
parent(alex, diana).
parent(beth, bob).
parent(beth, diana).
parent(charlie, anna).
parent(david, charlie).
parent(david, eva).

% Правила

% Отец
father(Father, Child) :- parent(Father, Child), male(Father).

% Мать
mother(Mother, Child) :- parent(Mother, Child), female(Mother).

% Сын
son(Child, Parent) :- parent(Parent, Child), male(Child).

% Дочь
daughter(Child, Parent) :- parent(Parent, Child), female(Child).

% Братья/сестры
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.

% Дедушка
grandfather(Grandpa, Grandchild) :- parent(Grandpa, Parent), parent(Parent, Grandchild), male(Grandpa).

% Бабушка
grandmother(Grandma, Grandchild) :- parent(Grandma, Parent), parent(Parent, Grandchild), female(Grandma).

% Дядя
uncle(Uncle, NieceNephew) :- parent(Parent, NieceNephew), sibling(Uncle, Parent), male(Uncle).

% Тетя
aunt(Aunt, NieceNephew) :- parent(Parent, NieceNephew), sibling(Aunt, Parent), female(Aunt).