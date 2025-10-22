% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
% parent(X, Y) means X is parent of Y
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent relationship
% grandparent(X, Z) means X is grandparent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandfather relationship (optional)
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Define grandmother relationship (optional)
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Example gender facts (optional)
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).