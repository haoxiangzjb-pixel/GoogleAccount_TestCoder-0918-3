(* OCaml module encapsulating mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x
  
  (* Trigonometric functions *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  
  (* Logarithmic functions *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log x
  let log10 x = 
    if x <= 0.0 then failwith "Log10 of non-positive number"
    else log10 x
  let exp x = exp x
  
  (* Absolute value and sign *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0
  
  (* Maximum and minimum *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end

(* Example usage *)
let () =
  Printf.printf "Using Math module:\n";
  Printf.printf "2.0 + 3.0 = %f\n" (Math.add 2.0 3.0);
  Printf.printf "5.0 - 2.0 = %f\n" (Math.subtract 5.0 2.0);
  Printf.printf "3.0 * 4.0 = %f\n" (Math.multiply 3.0 4.0);
  Printf.printf "10.0 / 2.0 = %f\n" (Math.divide 10.0 2.0);
  Printf.printf "2.0 ^ 3.0 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "sqrt(16.0) = %f\n" (Math.sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "log(e) = %f\n" (Math.log Math.e);
  Printf.printf "max(5.0, 3.0) = %f\n" (Math.max 5.0 3.0);
  Printf.printf "min(5.0, 3.0) = %f\n" (Math.min 5.0 3.0)