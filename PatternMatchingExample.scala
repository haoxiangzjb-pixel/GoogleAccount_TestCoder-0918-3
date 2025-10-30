object PatternMatchingExample extends App {
  def matchExample(input: Any): String = input match {
    case x: Int if x > 0 => s"Positive integer: $x"
    case 0 => "Zero"
    case x: Int => s"Negative integer: $x"
    case s: String if s.nonEmpty => s"Non-empty string: $s"
    case "" => "Empty string"
    case _: List[_] => "A list"
    case _ => "Something else"
  }

  // Ejemplos de uso
  println(matchExample(42))           // Positive integer: 42
  println(matchExample(-5))           // Negative integer: -5
  println(matchExample(0))            // Zero
  println(matchExample("Hello"))      // Non-empty string: Hello
  println(matchExample(""))           // Empty string
  println(matchExample(List(1,2,3)))  // A list
  println(matchExample(3.14))         // Something else
}