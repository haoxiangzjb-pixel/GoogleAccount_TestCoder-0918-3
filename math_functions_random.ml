(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方和平方根 *)
  let square x = x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  
  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else Stdlib.log x
  let log10 x = 
    if x <= 0.0 then failwith "Log10 of non-positive number"
    else Stdlib.log10 x
  
  (* 常数 *)
  let pi = Stdlib.pi
  let e = Stdlib.exp 1.0
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 阶乘 *)
  let factorial n = 
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n
  
  (* 取模运算 *)
  let modulo x y = 
    if y = 0.0 then failwith "Modulo by zero"
    else x -. (Stdlib.floor (x /. y)) *. y
end