% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(liz, sam).
parent(sam, ann).
parent(pat, jim).
parent(jim, kate).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系（不区分性别）：如果X是Y的父亲或母亲，且Y是Z的父亲或母亲，则X是Z的祖父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性
male(tom).
male(bob).
male(sam).
male(jim).

% 定义女性
female(liz).
female(ann).
female(pat).
female(kate).

% 定义孙子/孙女关系：如果X是Y的祖父母，则Y是X的孙子/孙女
grandchild(X, Y) :-
    grandparent(Y, X).

% 定义曾祖孙关系（更远的祖孙关系）
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).

greatgrandchild(X, Y) :-
    greatgrandparent(Y, X).