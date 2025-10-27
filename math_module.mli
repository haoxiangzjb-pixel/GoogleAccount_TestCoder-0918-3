(* OCaml模块接口：数学函数 *)
module Math : sig
  (* 基本算术运算 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float
  
  (* 幂运算 *)
  val power : float -> float -> float
  
  (* 平方和平方根 *)
  val square : float -> float
  val sqrt : float -> float
  
  (* 绝对值 *)
  val abs : float -> float
  
  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  
  (* 对数函数 *)
  val log : float -> float
  val log10 : float -> float
  
  (* 常数 *)
  val pi : float
  val e : float
  
  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float
  
  (* 阶乘 *)
  val factorial : int -> int
  
  (* 取模运算 *)
  val modulo : float -> float -> float
end