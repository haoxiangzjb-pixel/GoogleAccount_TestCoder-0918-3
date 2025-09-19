(* File: even_check.ml *)
(* Module for checking if numbers are even *)

(* Function to check if a number is even *)
let is_even n =
  n mod 2 = 0

(* Function to check if a number is odd *)
let is_odd n =
  not (is_even n)

(* Function that returns a string describing the number *)
let check_number n =
  if is_even n then
    Printf.sprintf "%d is even" n
  else
    Printf.sprintf "%d is odd" n

(* Example usage when running the file directly *)
let () =
  let test_numbers = [0; 1; 2; 3; 4; 5; 42; 99] in
  List.iter (fun n -> print_endline (check_number n)) test_numbers