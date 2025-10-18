% Family facts database in Prolog

% Gender facts
male(george).
male(philip).
male(charles).
male(mark).
male(andrew).
male(edward).
male(william).
male(harry).
male(archie).
female(mum).
female(elizabeth).
female(diana).
female(anne).
female(zara).
female(sarah).
female(sophie).
female(kate).
female(meghan).

% Parent-child relationships
parent(george, elizabeth).
parent(mum, elizabeth).
parent(george, philip).
parent(mum, philip).
parent(elizabeth, diana).
parent(philip, diana).
parent(elizabeth, charles).
parent(philip, charles).
parent(elizabeth, anne).
parent(philip, anne).
parent(elizabeth, andrew).
parent(philip, andrew).
parent(elizabeth, edward).
parent(philip, edward).
parent(diana, william).
parent(charles, william).
parent(diana, harry).
parent(charles, harry).
parent(anne, zara).
parent(mark, zara).
parent(anne, peter).
parent(mark, peter).
parent(andrew, beatrice).
parent(sarah, beatrice).
parent(andrew, eugenie).
parent(sarah, eugenie).
parent(edward, louise).
parent(sophie, louise).
parent(edward, james).
parent(sophie, james).
parent(william, george).
parent(kate, george).
parent(william, charlotte).
parent(kate, charlotte).
parent(william, louis).
parent(kate, louis).
parent(harry, archie).
parent(meghan, archie).

% Spouse relationships
spouse(elizabeth, philip).
spouse(philip, elizabeth).
spouse(charles, diana).
spouse(diana, charles).
spouse(charles, camilla).
spouse(camilla, charles).
spouse(anne, tim).
spouse(tim, anne).
spouse(andrew, sarah).
spouse(sarah, andrew).
spouse(edward, sophie).
spouse(sophie, edward).
spouse(william, kate).
spouse(kate, william).
spouse(harry, meghan).
spouse(meghan, harry).
spouse(mark, anne).
spouse(anne, mark).

% Define rules based on facts
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), grandparent(X, Z).
grandfather(X, Z) :- male(X), grandparent(X, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).