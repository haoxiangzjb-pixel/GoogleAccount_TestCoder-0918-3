<?php

class Car {
    private $isRunning = false;

    public function start() {
        if ($this->isRunning) {
            echo "汽车已经在运行中。\n";
        } else {
            $this->isRunning = true;
            echo "汽车启动成功。\n";
        }
    }

    public function stop() {
        if (!$this->isRunning) {
            echo "汽车已经停止。\n";
        } else {
            $this->isRunning = false;
            echo "汽车已停止。\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? "运行中" : "已停止";
    }
}

// 示例用法
// $myCar = new Car();
// $myCar->start();
// $myCar->stop();
// echo "当前状态: " . $myCar->getStatus() . "\n";

?>