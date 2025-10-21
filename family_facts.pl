% База фактов о семье

% Мужчины
man(alex).
man(bob).
man(charlie).
man(david).

% Женщины
woman(eva).
woman(fiona).
woman(grace).
woman(helen).

% Браки
married(alex, eva).
married(bob, fiona).

% Родительские отношения (parent, child)
parent(alex, charlie).
parent(alex, grace).
parent(eva, charlie).
parent(eva, grace).
parent(bob, david).
parent(bob, helen).
parent(fiona, david).
parent(fiona, helen).

% Правило: X - бабушка Y, если X - родитель родителя Y и X - женщина
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    woman(X).

% Правило: X - дедушка Y, если X - родитель родителя Y и X - мужчина
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    man(X).

% Правило: X и Y - братья/сёстры, если у них одинаковые родители и они разного пола
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.