<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico chamado quando tentamos definir um valor para uma propriedade inacessível
    public function __set($nome, $valor)
    {
        echo "Definindo a propriedade '$nome' com o valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico chamado quando tentamos obter o valor de uma propriedade inacessível
    public function __get($nome)
    {
        echo "Obtendo o valor da propriedade '$nome'\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico chamado quando tentamos chamar um método inacessível
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com os argumentos: " . implode(', ', $argumentos) . "\n";
    }

    // Método mágico chamado quando tentamos chamar um método estático inacessível
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar o método estático '$nome' com os argumentos: " . implode(', ', $argumentos) . "\n";
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com " . count($this->propriedades) . " propriedade(s)\n";
    }

    // Método mágico chamado quando o objeto é instanciado
    public function __construct()
    {
        echo "Objeto da classe ClasseMagica criado\n";
    }

    // Método mágico chamado quando o objeto é destruído
    public function __destruct()
    {
        echo "Objeto da classe ClasseMagica destruído\n";
    }

    // Método mágico chamado quando verificamos se uma propriedade existe
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando uma propriedade é unset
    public function __unset($nome)
    {
        echo "Removendo a propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }
}