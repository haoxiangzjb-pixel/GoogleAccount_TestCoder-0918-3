<?php

class Car {
    private $make;
    private $model;

    public function __construct($make, $model) {
        $this->make = $make;
        $this->model = $model;
    }

    public function start() {
        echo "启动 {$this->make} {$this->model} 汽车引擎！\n";
    }
}

?>