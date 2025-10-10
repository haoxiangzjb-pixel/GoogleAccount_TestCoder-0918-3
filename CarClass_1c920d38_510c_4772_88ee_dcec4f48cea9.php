<?php

class Car {
    private $started = false;

    public function start() {
        if (!$this->started) {
            $this->started = true;
            echo "Car started.\n";
        } else {
            echo "Car is already running.\n";
        }
    }
}

?>