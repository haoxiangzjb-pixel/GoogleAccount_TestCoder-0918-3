(* 测试数学模块 *)
open Math_functions_random

let () =
  Printf.printf "Testing Math module:\n";
  
  (* 基本算术运算 *)
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (Math.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (Math.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (Math.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (Math.divide 10.0 2.0);
  
  (* 幂运算 *)
  Printf.printf "Power: 2.0 ^ 3.0 = %f\n" (Math.power 2.0 3.0);
  
  (* 平方和平方根 *)
  Printf.printf "Square of 4.0: %f\n" (Math.square 4.0);
  Printf.printf "Square root of 16.0: %f\n" (Math.sqrt 16.0);
  
  (* 三角函数 *)
  Printf.printf "Sin of pi/2: %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "Cos of 0: %f\n" (Math.cos 0.0);
  
  (* 对数函数 *)
  Printf.printf "Natural log of e: %f\n" (Math.log Math.e);
  Printf.printf "Log base 10 of 100: %f\n" (Math.log10 100.0);
  
  (* 最大值和最小值 *)
  Printf.printf "Max of 5.0 and 3.0: %f\n" (Math.max 5.0 3.0);
  Printf.printf "Min of 5.0 and 3.0: %f\n" (Math.min 5.0 3.0);
  
  (* 阶乘 *)
  Printf.printf "Factorial of 5: %d\n" (Math.factorial 5);
  
  (* 取模运算 *)
  Printf.printf "Modulo of 10.0 and 3.0: %f\n" (Math.modulo 10.0 3.0);
  
  Printf.printf "Pi constant: %f\n" Math.pi;
  Printf.printf "E constant: %f\n" Math.e