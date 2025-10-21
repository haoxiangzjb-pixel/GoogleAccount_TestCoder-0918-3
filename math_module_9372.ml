(* OCaml Math Module *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec pow acc n =
      if n = 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else
      let rec iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then new_guess
        else iter new_guess
      in
      iter 1.0

  (* Factorial *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_iter x y =
      if y = 0 then x
      else gcd_iter y (x mod y)
    in
    gcd_iter (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    let rec is_prime_iter divisor =
      if divisor * divisor > n then true
      else if n mod divisor = 0 then false
      else is_prime_iter (divisor + 1)
    in
    if n < 2 then false
    else is_prime_iter 2

  (* Absolute value *)
  let abs x = if x < 0 then -x else x

  (* Maximum of two numbers *)
  let max x y = if x > y then x else y

  (* Minimum of two numbers *)
  let min x y = if x < y then x else y
end