% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(алексей).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(наташа).

% Родители (parent/2: parent(родитель, ребёнок))
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, алексей).
parent(пётр, наташа).
parent(анна, алексей).
parent(анна, наташа).
parent(андрей, сергей).
parent(екатерина, сергей).

% Супруги (spouse/2: spouse(супруг1, супруг2))
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, анна).
spouse(анна, пётр).
spouse(андрей, екатерина).
spouse(екатерина, андрей).

% Правила (Rules)

% Родитель
parent(X, Y) :- parent(X, Y).

% Мать (mother/2: mother(мать, ребёнок))
mother(X, Y) :- female(X), parent(X, Y).

% Отец (father/2: father(отец, ребёнок))
father(X, Y) :- male(X), parent(X, Y).

% Ребёнок (child/2: child(ребёнок, родитель))
child(X, Y) :- parent(Y, X).

% Сын (son/2: son(сын, родитель))
son(X, Y) :- male(X), parent(Y, X).

% Дочь (daughter/2: daughter(дочь, родитель))
daughter(X, Y) :- female(X), parent(Y, X).

% Брат (brother/2: brother(брат, человек))
brother(X, Y) :- male(X), father(Z, X), father(Z, Y), X \= Y.

% Сестра (sister/2: sister(сестра, человек))
sister(X, Y) :- female(X), father(Z, X), father(Z, Y), X \= Y.

% Дедушка (grandfather/2: grandfather(дедушка, внук/внучка))
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка (grandmother/2: grandmother(бабушка, внук/внучка))
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Двоюродный брат (cousin/2: cousin(человек1, человек2))
cousin(X, Y) :- parent(Z, X), parent(W, Y), brother(Z, W).
cousin(X, Y) :- parent(Z, X), parent(W, Y), sister(Z, W).