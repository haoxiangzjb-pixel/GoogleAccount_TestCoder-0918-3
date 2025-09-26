% База фактов о семье

% Предикаты: parent(Родитель, Ребенок), male(Имя), female(Имя)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).

% Женщины
female(anna).
female(beth).
female(cathy).
female(diana).

% Родительские отношения
parent(alex, bob).     % Алекс - отец Боба
parent(anna, bob).     % Анна - мать Боба
parent(alex, cathy).   % Алекс - отец Кэти
parent(anna, cathy).   % Анна - мать Кэти
parent(bob, david).    % Боб - отец Дэвида
parent(beth, david).   % Бет - мать Дэвида
parent(cathy, diana).  % Кэти - мать Дианы
parent(charlie, diana).% Чарли - отец Дианы