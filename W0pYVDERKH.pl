% 祖孙关系Prolog规则

% 定义父子关系示例（可以扩展）
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖先关系（更通用）：如果X直接是Y的父辈，或者X是Y的父辈的祖先
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 祖孙关系：如果X是Z的祖先，且X与Z之间恰好隔了两代
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(tom).
male(bob).
male(jim).
male(pat).

female(ann).
female(liz).