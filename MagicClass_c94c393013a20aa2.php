<?php

/**
 * Classe de exemplo demonstrando propriedades e métodos mágicos do PHP.
 */
class MagicClass
{
    // Propriedades privadas para demonstrar __get e __set
    private $data = [];
    private $specialValue;

    /**
     * __construct: Executado quando um novo objeto é instanciado.
     */
    public function __construct($initialValue = null)
    {
        $this->specialValue = $initialValue;
        echo "Objeto criado com valor inicial: " . ($initialValue ?? 'nenhum') . "\n";
    }

    /**
     * __destruct: Executado quando o objeto é destruído.
     */
    public function __destruct()
    {
        echo "Objeto destruído.\n";
    }

    /**
     * __get: Executado ao acessar uma propriedade inacessível (privada/inexistente).
     */
    public function __get($name)
    {
        if (array_key_exists($name, $this->data)) {
            return $this->data[$name];
        }
        echo "Acesso à propriedade indefinida '$name'.\n";
        return null;
    }

    /**
     * __set: Executado ao atribuir valor a uma propriedade inacessível.
     */
    public function __set($name, $value)
    {
        echo "Atribuindo valor '$value' à propriedade '$name'.\n";
        $this->data[$name] = $value;
    }

    /**
     * __isset: Executado ao chamar isset() ou empty() em propriedades inacessíveis.
     */
    public function __isset($name)
    {
        echo "Verificando se '$name' está definida.\n";
        return isset($this->data[$name]);
    }

    /**
     * __unset: Executado ao chamar unset() em uma propriedade inacessível.
     */
    public function __unset($name)
    {
        echo "Removendo propriedade '$name'.\n";
        unset($this->data[$name]);
    }

    /**
     * __call: Executado ao invocar um método inacessível ou inexistente.
     */
    public function __call($name, $arguments)
    {
        echo "Chamando método '$name' com argumentos: " . implode(', ', $arguments) . "\n";
    }

    /**
     * __callStatic: Executado ao invocar um método estático inacessível ou inexistente.
     */
    public static function __callStatic($name, $arguments)
    {
        echo "Chamando método estático '$name' com argumentos: " . implode(', ', $arguments) . "\n";
    }

    /**
     * __toString: Executado quando o objeto é tratado como uma string.
     */
    public function __toString()
    {
        return "Instância de MagicClass com valor especial: " . ($this->specialValue ?? 'null');
    }

    /**
     * __invoke: Executado quando o objeto é tratado como uma função.
     */
    public function __invoke($param)
    {
        echo "Objeto invocado como função com parâmetro: $param\n";
    }

    /**
     * __set_state: Executado ao usar var_export() no objeto.
     */
    public static function __set_state($an_array)
    {
        echo "Recriando objeto a partir de array exportado.\n";
        $obj = new MagicClass();
        $obj->data = $an_array['data'] ?? [];
        return $obj;
    }

    /**
     * __clone: Executado quando o objeto é clonado.
     */
    public function __clone()
    {
        echo "Objeto clonado.\n";
    }

    /**
     * __debugInfo: Executado ao usar var_dump() no objeto.
     */
    public function __debugInfo()
    {
        return [
            'specialValue' => $this->specialValue,
            'dataCount' => count($this->data)
        ];
    }
}

// Exemplo de uso (pode ser removido se for apenas um include)
// $obj = new MagicClass("Teste");
// $obj->nome = "João";
// echo $obj->nome . "\n";
// echo $obj . "\n";
// $obj("Hello World");
// var_dump($obj);
?>
