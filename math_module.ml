(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x

  (* Trigonometric functions *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x

  (* Logarithmic functions *)
  let ln x = Stdlib.log x
  let log10 x = Stdlib.log10 x
  let log_base base x = (Stdlib.log x) /. (Stdlib.log base)

  (* Absolute value and sign *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = if x > 0.0 then 1.0 else if x < 0.0 then -1.0 else 0.0

  (* Constants *)
  let pi = Stdlib.pi
  let e = Stdlib.exp 1.0

  (* Minimum and maximum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Factorial *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd' a b =
      if b = 0 then abs a
      else gcd' b (a mod b)
    in gcd' (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end