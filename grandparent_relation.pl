% 定义父母关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义男性和女性的基本事实（可选，用于扩展）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 祖父关系规则：如果X是Y的父母亲，且Y是Z的父母亲，则X是Z的祖父或祖母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 祖父关系规则（仅限男性）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 祖母关系规则（仅限女性）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 子女关系规则（反向关系）
child(X, Y) :-
    parent(Y, X).

% 孙子/孙女关系规则
grandchild(X, Y) :-
    grandparent(Y, X).

% 兄弟姐妹关系规则（扩展功能）
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 示例查询：
% ?- grandparent(tom, ann).  % 检查tom是否是ann的祖父母
% ?- grandparent(tom, jim).  % 检查tom是否是jim的祖父母
% ?- grandparent(X, jim).    % 找出jim的祖父母
% ?- grandchild(jim, tom).   % 检查jim是否是tom的孙子/孙女