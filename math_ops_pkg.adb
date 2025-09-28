package Math_Operations is

    -- Функция для сложения двух целых чисел
    function Add(A, B : Integer) return Integer;

    -- Функция для вычитания двух целых чисел
    function Subtract(A, B : Integer) return Integer;

    -- Функция для умножения двух целых чисел
    function Multiply(A, B : Integer) return Integer;

    -- Функция для деления двух целых чисел (целочисленное деление)
    function Divide(A, B : Integer) return Integer;

    -- Функция для вычисления квадратного корня (аппроксимация)
    function Sqrt(X : Float) return Float;

end Math_Operations;

package body Math_Operations is

    function Add(A, B : Integer) return Integer is
    begin
        return A + B;
    end Add;

    function Subtract(A, B : Integer) return Integer is
    begin
        return A - B;
    end Subtract;

    function Multiply(A, B : Integer) return Integer is
    begin
        return A * B;
    end Multiply;

    function Divide(A, B : Integer) return Integer is
    begin
        if B = 0 then
            raise Constraint_Error with "Division by zero";
        end if;
        return A / B;
    end Divide;

    function Sqrt(X : Float) return Float is
        Guess : Float := X;
        Tolerance : constant Float := 0.0001;
    begin
        if X < 0.0 then
            raise Constraint_Error with "Square root of negative number";
        end if;

        loop
            exit when (Guess - X / Guess) ** 2 < Tolerance;
            Guess := (Guess + X / Guess) / 2.0;
        end loop;

        return Guess;
    end Sqrt;

end Math_Operations;