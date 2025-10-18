(* OCaml module for mathematical functions *)
module Math = struct
  (* Calculate the square of a number *)
  let square x = x *. x

  (* Calculate the cube of a number *)
  let cube x = x *. x *. x

  (* Calculate the absolute value *)
  let abs x = if x < 0. then -.x else x

  (* Calculate the factorial of an integer *)
  let factorial n =
    if n < 0 then
      raise (Invalid_argument "factorial: argument must be non-negative")
    else
      let rec aux acc i =
        if i <= 1 then acc
        else aux (acc * i) (i - 1)
      in
      aux 1 n

  (* Calculate the power of a number (base^exp) *)
  let pow base exp =
    if exp < 0 then
      1. /. (pow base (-exp))
    else
      let rec aux acc i =
        if i = 0 then acc
        else aux (acc *. base) (i - 1)
      in
      aux 1. exp

  (* Calculate the square root using Newton's method *)
  let sqrt x =
    if x < 0. then
      raise (Invalid_argument "sqrt: argument must be non-negative")
    else if x = 0. then
      0.
    else
      let rec aux guess =
        let new_guess = (guess +. x /. guess) /. 2. in
        if abs_float (new_guess -. guess) < 1e-10 then
          new_guess
        else
          aux new_guess
      in
      aux x

  (* Calculate the greatest common divisor *)
  let gcd a b =
    let rec aux a b =
      if b = 0 then a
      else aux b (a mod b)
    in
    aux (abs a) (abs b)

  (* Calculate the least common multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else (abs (a * b)) / (gcd a b)

  (* Calculate the distance between two points in 2D space *)
  let distance2d (x1, y1) (x2, y2) =
    sqrt ((x2 -. x1) ** 2. +. (y2 -. y1) ** 2.)

  (* Calculate the distance between two points in 3D space *)
  let distance3d (x1, y1, z1) (x2, y2, z2) =
    sqrt ((x2 -. x1) ** 2. +. (y2 -. y1) ** 2. +. (z2 -. z1) ** 2.)
end