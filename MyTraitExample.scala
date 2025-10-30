/**
 * Um trait Scala de exemplo contendo tanto métodos abstratos quanto concretos.
 * Métodos abstratos não têm implementação e devem ser implementados pelas classes que estendem este trait.
 * Métodos concretos têm implementação e podem ser usados diretamente.
 */
trait MyTraitExample {
  // Método abstrato - sem implementação
  def abstractMethod(x: Int): String
  
  // Outro método abstrato
  def anotherAbstractMethod: Int
  
  // Método concreto - com implementação
  def concreteMethod(): String = {
    "Este é um método concreto com implementação padrão"
  }
  
  // Outro método concreto
  def calculateSquare(x: Int): Int = x * x
  
  // Método concreto que usa métodos abstratos (template method pattern)
  def processValue(input: Int): String = {
    val result = abstractMethod(input)
    s"Resultado processado: $result"
  }
}

// Exemplo de classe que implementa o trait
class ConcreteImplementation extends MyTraitExample {
  def abstractMethod(x: Int): String = s"Valor recebido: $x"
  
  def anotherAbstractMethod: Int = 42
}