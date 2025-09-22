(* Функция для проверки четности числа *)
let is_even n =
  n mod 2 = 0

(* Пример использования *)
let () =
  let num = 4 in
  if is_even num then
    Printf.printf "%d - четное число\n" num
  else
    Printf.printf "%d - нечетное число\n" num