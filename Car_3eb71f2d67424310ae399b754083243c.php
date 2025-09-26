<?php

class Car {
    private $make;
    private $model;
    private $year;
    private $isRunning = false;

    public function __construct($make, $model, $year) {
        $this->make = $make;
        $this->model = $model;
        $this->year = $year;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->year} {$this->make} {$this->model} is now running.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->make} {$this->model} has been stopped.\n";
        } else {
            echo "The car is already off.\n";
        }
    }

    public function getMake() {
        return $this->make;
    }

    public function getModel() {
        return $this->model;
    }

    public function getYear() {
        return $this->year;
    }

    public function isRunning() {
        return $this->isRunning;
    }
}

?>