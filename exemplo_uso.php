<?php
include 'ClasseMagica_789456123.php';

// Criando uma instância da classe
$obj = new ClasseMagica();

// Usando o método mágico __set
$obj->nome = "João";
$obj->idade = 30;

// Usando o método mágico __get
echo $obj->nome . "\n";
echo $obj->idade . "\n";

// Usando o método mágico __isset
var_dump(isset($obj->nome));

// Usando o método mágico __unset
unset($obj->idade);

// Usando o método mágico __call
$obj->metodoInexistente("arg1", "arg2");

// Usando o método mágico __callStatic
ClasseMagica::__callStatic("metodoEstaticoInexistente", ["arg1", "arg2"]);

// Usando o método mágico __toString
echo $obj;

// O método __destruct será chamado automaticamente quando o script terminar