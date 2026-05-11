<?php

class MagicClass_6a77dccc5dff24ad
{
    private array $data = [];
    private string $prefix = 'default';

    /**
     * __get - Método mágico chamado ao acessar propriedades inacessíveis
     */
    public function __get(string $name): mixed
    {
        echo "[__get] Acessando propriedade: {$name}\n";
        return $this->data[$name] ?? null;
    }

    /**
     * __set - Método mágico chamado ao atribuir valores a propriedades inacessíveis
     */
    public function __set(string $name, mixed $value): void
    {
        echo "[__set] Definindo propriedade: {$name} = {$value}\n";
        $this->data[$name] = $value;
    }

    /**
     * __isset - Método mágico chamado ao usar isset() ou empty() em propriedades inacessíveis
     */
    public function __isset(string $name): bool
    {
        echo "[__isset] Verificando se existe: {$name}\n";
        return isset($this->data[$name]);
    }

    /**
     * __unset - Método mágico chamado ao usar unset() em propriedades inacessíveis
     */
    public function __unset(string $name): void
    {
        echo "[__unset] Removendo propriedade: {$name}\n";
        unset($this->data[$name]);
    }

    /**
     * __call - Método mágico chamado ao invocar métodos inacessíveis
     */
    public function __call(string $name, array $arguments): mixed
    {
        echo "[__call] Chamando método: {$name} com argumentos: " . json_encode($arguments) . "\n";
        return "Método {$name} executado magicamente!";
    }

    /**
     * __callStatic - Método mágico chamado ao invocar métodos estáticos inacessíveis
     */
    public static function __callStatic(string $name, array $arguments): mixed
    {
        echo "[__callStatic] Chamando método estático: {$name} com argumentos: " . json_encode($arguments) . "\n";
        return "Método estático {$name} executado magicamente!";
    }

    /**
     * __toString - Método mágico chamado ao converter objeto para string
     */
    public function __toString(): string
    {
        echo "[__toString] Convertendo para string\n";
        return "MagicClass com prefixo: {$this->prefix} e " . count($this->data) . " propriedades";
    }

    /**
     * __invoke - Método mágico chamado ao tratar o objeto como função
     */
    public function __invoke(string $message): string
    {
        echo "[__invoke] Objeto invocado como função\n";
        return "Invocação recebida: {$message}";
    }

    /**
     * __construct - Método construtor (também considerado mágico)
     */
    public function __construct(string $prefix = 'default')
    {
        echo "[__construct] Objeto criado com prefixo: {$prefix}\n";
        $this->prefix = $prefix;
    }

    /**
     * __destruct - Método destrutor (também considerado mágico)
     */
    public function __destruct()
    {
        echo "[__destruct] Objeto sendo destruído\n";
    }

    /**
     * __clone - Método mágico chamado ao clonar o objeto
     */
    public function __clone()
    {
        echo "[__clone] Objeto clonado\n";
        $this->data = array_merge([], $this->data);
    }

    /**
     * __sleep - Método mágico chamado antes de serializar
     */
    public function __sleep(): array
    {
        echo "[__sleep] Preparando para serialização\n";
        return ['data', 'prefix'];
    }

    /**
     * __wakeup - Método mágico chamado após desserializar
     */
    public function __wakeup(): void
    {
        echo "[__wakeup] Objeto desserializado\n";
    }

    /**
     * __set_state - Método mágico estático para exportar código PHP
     */
    public static function __set_state(array $properties): object
    {
        echo "[__set_state] Criando instância via var_export\n";
        $obj = new self($properties['prefix'] ?? 'default');
        $obj->data = $properties['data'] ?? [];
        return $obj;
    }

    /**
     * __debugInfo - Método mágico chamado ao usar var_dump()
     */
    public function __debugInfo(): array
    {
        echo "[__debugInfo] Gerando informações de debug\n";
        return [
            'prefix' => $this->prefix,
            'propertyCount' => count($this->data),
            'properties' => $this->data
        ];
    }
}

// Exemplo de uso (descomente para testar)
/*
$obj = new MagicClass_6a77dccc5dff24ad('meu_prefixo');
$obj->nome = 'João';
$obj->idade = 30;
echo $obj->nome . "\n";
var_dump(isset($obj->idade));
unset($obj->idade);
echo $obj->metodoMagico('arg1', 'arg2') . "\n";
echo MagicClass_6a77dccc5dff24ad::metodoEstaticoMagico('x', 'y') . "\n";
echo $obj . "\n";
echo $obj('Olá mundo!') . "\n";
$cloned = clone $obj;
$serialized = serialize($obj);
$unserialized = unserialize($serialized);
var_dump($obj);
*/
