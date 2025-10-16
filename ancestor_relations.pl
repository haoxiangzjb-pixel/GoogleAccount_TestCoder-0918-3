% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z), 
    male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的母亲，则X是Z的祖母
grandmother(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z), 
    female(X).

% 定义祖父母关系（无论是祖父还是祖母）
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义男性和女性的基本事实（用于区分祖父和祖母）
male(tom).
male(bob).
male(jim).
female(liz).
female(pat).
female(ann).

% 定义祖先关系（递归定义）
ancestor(X, Z) :- 
    parent(X, Z).
    
ancestor(X, Z) :- 
    parent(X, Y), 
    ancestor(Y, Z).