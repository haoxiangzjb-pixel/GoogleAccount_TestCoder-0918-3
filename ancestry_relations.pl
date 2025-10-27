% 定义基本的家庭关系事实
parent(john, mary).
parent(john, tom).
parent(mary, ann).
parent(mary, bob).
parent(tom, lisa).
parent(tom, jack).
parent(ann, sarah).
parent(bob, rick).

% 祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 祖父关系规则（如果需要单独定义）
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 祖母关系规则（如果需要单独定义）
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 性别定义（可选，用于祖父/祖母关系）
male(john).
male(tom).
male(bob).
male(jack).
male(rick).

female(mary).
female(ann).
female(lisa).
female(sarah).