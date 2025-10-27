% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖父关系规则（如果需要区分性别）
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    X = tom.  % 假设tom是男性

% 定义祖母关系规则（如果需要区分性别）
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    X \= tom.  % 除了tom之外的祖父母是祖母

% 定义孙子/孙女关系规则
grandchild(X, Z) :-
    parent(Y, X),
    parent(Z, Y).

% 定义曾祖孙关系（额外扩展）
greatgrandparent(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z).