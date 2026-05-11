% Prolog rules for grandparent relationship
% grandparent(X, Y) is true if X is a grandparent of Y

grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% Example facts (can be modified or extended)
parent(john, mary).
parent(mary, ann).
parent(john, tom).
parent(tom, bob).
parent(lisa, tom).

% Sample queries:
% ?- grandparent(john, ann).  % true
% ?- grandparent(john, bob).  % true
% ?- grandparent(mary, bob).  % false
