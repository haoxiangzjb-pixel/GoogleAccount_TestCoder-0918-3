with Ada.Float_Text_IO;
with Ada.Numerics;
with Ada.Numerics.Elementary_Functions;
with Ada.Numerics.Real_Arrays;
with Ada.Text_IO;

package body Math_Numbers is

   use Ada.Numerics;
   use Ada.Numerics.Elementary_Functions;
   use Ada.Numerics.Real_Arrays;
   use Ada.Text_IO;

   -- Базовые арифметические операции
   function "+" (A, B : Float) return Float is
   begin
      return A + B;
   end "+";

   function "-" (A, B : Float) return Float is
   begin
      return A - B;
   end "-";

   function "*" (A, B : Float) return Float is
   begin
      return A * B;
   end "*";

   function "/" (A, B : Float) return Float is
   begin
      return A / B;
   end "/";

   -- Расширенные математические функции
   function Square (X : Float) return Float is
   begin
      return X * X;
   end Square;

   function Cube (X : Float) return Float is
   begin
      return X * X * X;
   end Cube;

   function Power (Base, Exponent : Float) return Float is
   begin
      return Exp (Exponent * Log (Base));
   end Power;

   function Square_Root (X : Float) return Float is
   begin
      return Sqrt (X);
   end Square_Root;

   function Cube_Root (X : Float) return Float is
   begin
      return Power (X, 1.0 / 3.0);
   end Cube_Root;

   function Absolute_Value (X : Float) return Float is
   begin
      if X < 0.0 then
         return -X;
      else
         return X;
      end if;
   end Absolute_Value;

   -- Тригонометрические функции
   function Sine (X : Float) return Float is
   begin
      return Sin (X);
   end Sine;

   function Cosine (X : Float) return Float is
   begin
      return Cos (X);
   end Cosine;

   function Tangent (X : Float) return Float is
   begin
      return Tan (X);
   end Tangent;

   function Arcsine (X : Float) return Float is
   begin
      return Asin (X);
   end Arcsine;

   function Arccosine (X : Float) return Float is
   begin
      return Acos (X);
   end Arccosine;

   function Arctangent (X : Float) return Float is
   begin
      return Atan (X);
   end Arctangent;

   -- Гиперболические функции
   function Sinh (X : Float) return Float is
   begin
      return Sinh (X);
   end Sinh;

   function Cosh (X : Float) return Float is
   begin
      return Cosh (X);
   end Cosh;

   function Tanh (X : Float) return Float is
   begin
      return Tanh (X);
   end Tanh;

   -- Логарифмы и экспоненты
   function Natural_Log (X : Float) return Float is
   begin
      return Log (X);
   end Natural_Log;

   function Log10 (X : Float) return Float is
   begin
      return Log (X) / Log (10.0);
   end Log10;

   function Log_N (Base, X : Float) return Float is
   begin
      return Log (X) / Log (Base);
   end Log_N;

   function Exp (X : Float) return Float is
   begin
      return Exp (X);
   end Exp;

   -- Факториал и комбинаторика
   function Factorial (N : Positive) return Long_Integer is
      Result : Long_Integer := 1;
   begin
      for I in 1 .. N loop
         Result := Result * Long_Integer (I);
      end loop;
      return Result;
   end Factorial;

   function Binomial_Coeff (N, K : Positive) return Long_Integer is
   begin
      if K > N then
         return 0;
      elsif K = 0 or K = N then
         return 1;
      else
         -- Используем симметрию: C(n,k) = C(n,n-k)
         declare
            K' := if K > N - K then N - K else K;
         begin
            Result : Long_Integer := 1;
            for I in 1 .. K' loop
               Result := Result * Long_Integer (N - K' + I) / Long_Integer (I);
            end loop;
            return Result;
         end;
      end if;
   end Binomial_Coeff;

   -- Сравнения и отклонение
   function Is_Zero (X : Float; Epsilon : Float := 1.0E-12) return Boolean is
   begin
      return Absolute_Value (X) < Epsilon;
   end Is_Zero;

   function Abs_Difference (A, B : Float) return Float is
   begin
      return Absolute_Value (A - B);
   end Abs_Difference;

   function Max (A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;

   function Min (A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

   function Clamp (Value, Low, High : Float) return Float is
      Temp : Float;
   begin
      if Low > High then
         Temp := Low;
         Low := High;
         High := Temp;
      end if;
      if Value < Low then
         return Low;
      elsif Value > High then
         return High;
      else
         return Value;
      end if;
   end Clamp;

   -- Преобразование углов
   function Degrees_To_Radians (Degrees : Float) return Float is
   begin
      return Degrees * Pi / 180.0;
   end Degrees_To_Radians;

   function Radians_To_Degrees (Radians : Float) return Float is
   begin
      return Radians * 180.0 / Pi;
   end Radians_To_Degrees;

   -- Статистические функции
   function Mean (Data : Vector) return Float is
      Sum : Float := 0.0;
   begin
      if Data'Length = 0 then
         return 0.0;
      end if;
      for I in Data'Range loop
         Sum := Sum + Data (I);
      end loop;
      return Sum / Float (Data'Length);
   end Mean;

   function Standard_Deviation (Data : Vector) return Float is
      M : Float := Mean (Data);
      Sum_Squares : Float := 0.0;
   begin
      if Data'Length < 2 then
         return 0.0;
      end if;
      for I in Data'Range loop
         Sum_Squares := Sum_Squares + (Data (I) - M) ** 2;
      end loop;
      return Sqrt (Sum_Squares / Float (Data'Length));
   end Standard_Deviation;

   function Sum (Data : Vector) return Float is
      Result : Float := 0.0;
   begin
      for I in Data'Range loop
         Result := Result + Data (I);
      end loop;
      return Result;
   end Sum;

   function Product (Data : Vector) return Float is
      Result : Float := 1.0;
   begin
      for I in Data'Range loop
         Result := Result * Data (I);
      end loop;
      return Result;
   end Product;

end Math_Numbers;
