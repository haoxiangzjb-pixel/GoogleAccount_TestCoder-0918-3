% Prolog规则：判断祖孙关系

% 定义父子关系的示例事实（可以扩展）
% parent(父节点, 子节点)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 祖父关系规则：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 祖母关系规则：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 祖先关系规则：X是Y的祖先（更通用的规则）
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% 祖孙关系规则：X是Y的祖父母，如果X是Y的祖先，且他们之间恰好相隔两代
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 定义性别（用于区分祖父和祖母）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).