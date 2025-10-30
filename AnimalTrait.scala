/**
 * Um trait Scala que demonstra métodos abstratos e concretos
 */
trait Animal {
  // Método abstrato - deve ser implementado pelas classes que estenderem este trait
  def nome: String
  
  // Método abstrato - deve ser implementado pelas classes que estenderem este trait
  def fazerSom(): String
  
  // Método concreto - fornece uma implementação padrão
  def dormir(): String = {
    s"${nome} está dormindo..."
  }
  
  // Método concreto - fornece uma implementação padrão
  def descricao(): String = {
    s"Este é um animal chamado ${nome}"
  }
}

// Exemplo de uso do trait
class Cachorro(val nome: String) extends Animal {
  def fazerSom(): String = "Au au!"
}

class Gato(val nome: String) extends Animal {
  def fazerSom(): String = "Miau!"
}

// Exemplo de uso
object Main extends App {
  val rex = new Cachorro("Rex")
  val mia = new Gato("Mia")
  
  println(rex.descricao())
  println(rex.fazerSom())
  println(rex.dormir())
  
  println(mia.descricao())
  println(mia.fazerSom())
  println(mia.dormir())
}