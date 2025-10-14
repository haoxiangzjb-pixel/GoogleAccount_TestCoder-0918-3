-- math_operations-kd83a.ads
-- Пакет Ada для базовых математических операций

package Math_Operations is

   -- Функция для сложения двух целых чисел
   function Add(A, B : Integer) return Integer;

   -- Функция для вычитания двух целых чисел
   function Subtract(A, B : Integer) return Integer;

   -- Функция для умножения двух целых чисел
   function Multiply(A, B : Integer) return Integer;

   -- Функция для деления двух целых чисел (возвращает результат и остаток)
   procedure Divide(Dividend, Divisor : Integer; Quotient, Remainder : out Integer);
   -- Процедура генерирует исключение при делении на ноль

end Math_Operations;