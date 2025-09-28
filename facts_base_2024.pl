% База фактов о семье

% Предикаты для родителей
% parent(X, Y) означает, что X - родитель Y
parent(anna, boris).
parent(anna, clara).
parent(dmitry, boris).
parent(dmitry, clara).
parent(boris, egor).
parent(boris, fedia).
parent(galina, egor).
parent(galina, fedia).

% Предикаты для брака
% married(X, Y) означает, что X и Y женаты (с учетом симметрии)
married(anna, dmitry).
married(dmitry, anna).
married(boris, galina).
married(galina, boris).

% Пол
% male(X) - X - мужчина
male(boris).
male(dmitry).
male(egor).
male(fedia).

% female(X) - X - женщина
female(anna).
female(clara).
female(galina).