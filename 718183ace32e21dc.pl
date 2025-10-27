% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (parent(родитель, ребенок))
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(beth, david).
parent(bob, elena).
parent(beth, elena).
parent(charlie, diana).
parent(clara, diana).

% Семейные пары (супруги)
spouse(alex, anna).
spouse(anna, alex).
spouse(bob, beth).
spouse(beth, bob).
spouse(charlie, clara).
spouse(clara, charlie).

% Правила

% Ребенок
child(X, Y) :- parent(Y, X).

% Отношение отца
father(X, Y) :- male(X), parent(X, Y).

% Отношение матери
mother(X, Y) :- female(X), parent(X, Y).

% Брат
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.

% Сестра
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя
uncle(X, Z) :- male(X), (sibling(X, Y); spouse(X, W), sibling(W, Y)), parent(Y, Z).

% Тетя
aunt(X, Z) :- female(X), (sibling(X, Y); spouse(X, W), sibling(W, Y)), parent(Y, Z).

% Родной брат или сестра
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.