package Math_Numbers is
   pragma Pure;

   -- Базовые константы
   Pi    : constant := 3.14159265358979323846;
   E     : constant := 2.71828182845904523536;
   Golden_Ratio : constant := 1.61803398874989484820;

   -- Основные арифметические операции
   function "+" (A, B : Float) return Float;
   function "-" (A, B : Float) return Float;
   function "*" (A, B : Float) return Float;
   function "/" (A, B : Float) return Float;

   -- Расширенные математические функции
   function Square (X : Float) return Float;
   function Cube (X : Float) return Float;
   function Power (Base, Exponent : Float) return Float;
   function Square_Root (X : Float) return Float;
   function Cube_Root (X : Float) return Float;
   function Absolute_Value (X : Float) return Float;

   -- Тригонометрические функции (в радианах)
   function Sine (X : Float) return Float;
   function Cosine (X : Float) return Float;
   function Tangent (X : Float) return Float;
   function Arcsine (X : Float) return Float;
   function Arccosine (X : Float) return Float;
   function Arctangent (X : Float) return Float;

   -- Гиперболические функции
   function Sinh (X : Float) return Float;
   function Cosh (X : Float) return Float;
   function Tanh (X : Float) return Float;

   -- Логарифмы и экспоненты
   function Natural_Log (X : Float) return Float;
   function Log10 (X : Float) return Float;
   function Log_N (Base, X : Float) return Float;
   function Exp (X : Float) return Float;

   -- Факториал и комбинаторика
   function Factorial (N : Positive) return Long_Integer;
   function Binomial_Coeff (N, K : Positive) return Long_Integer;

   -- Сравнения и абсолютное отклонение
   function Is_Zero (X : Float; Epsilon : Float := 1.0E-12) return Boolean;
   function Abs_Difference (A, B : Float) return Float;
   function Max (A, B : Float) return Float;
   function Min (A, B : Float) return Float;
   function Clamp (Value, Low, High : Float) return Float;

   -- Преобразование углов
   function Degrees_To_Radians (Degrees : Float) return Float;
   function Radians_To_Degrees (Radians : Float) return Float;

   -- Статистические функции
   function Mean (Data : Vector) return Float;
   function Standard_Deviation (Data : Vector) return Float;
   function Sum (Data : Vector) return Float;
   function Product (Data : Vector) return Float;

private
   type Vector is array (Positive range <>) of Float;

end Math_Numbers;
