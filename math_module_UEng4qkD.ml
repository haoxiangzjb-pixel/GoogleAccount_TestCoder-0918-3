(* OCaml module for mathematical functions *)

module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* Power and exponential functions *)
  let square x = x *. x
  let cube x = x *. x *. x
  let power x n = 
    let rec pow acc i =
      if i = 0 then acc
      else pow (acc *. x) (i - 1)
    in pow 1.0 n

  (* Trigonometric functions *)
  let sin = Stdlib.sin
  let cos = Stdlib.cos
  let tan = Stdlib.tan
  let asin = Stdlib.asin
  let acos = Stdlib.acos
  let atan = Stdlib.atan
  let atan2 y x = Stdlib.atan2 y x

  (* Logarithmic and exponential functions *)
  let exp = Stdlib.exp
  let log = Stdlib.log  (* natural logarithm *)
  let log10 = Stdlib.log10
  let sqrt = Stdlib.sqrt

  (* Absolute value and sign *)
  let abs = Stdlib.abs_float
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Minimum and maximum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Constants *)
  let pi = Stdlib.pi
  let e = exp 1.0

  (* Degree/radian conversion *)
  let to_radians deg = deg *. pi /. 180.0
  let to_degrees rad = rad *. 180.0 /. pi

  (* Factorial *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* Greatest Common Divisor *)
  let rec gcd a b =
    if b = 0 then a
    else gcd b (a mod b)

  (* Least Common Multiple *)
  let lcm a b = abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    let rec is_prime_helper d =
      if d * d > n then true
      else if n mod d = 0 then false
      else is_prime_helper (d + 1)
    in
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else is_prime_helper 3
end