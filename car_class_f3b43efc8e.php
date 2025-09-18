<?php

class Car {
    private $brand;
    private $model;
    private $isRunning;

    // 构造函数
    public function __construct($brand, $model) {
        $this->brand = $brand;
        $this->model = $model;
        $this->isRunning = false;
    }

    // 启动方法
    public function start() {
        if ($this->isRunning) {
            return $this->brand . " " . $this->model . " 已经启动了。";
        } else {
            $this->isRunning = true;
            return $this->brand . " " . $this->model . " 启动成功！";
        }
    }

    // 熄火方法
    public function stop() {
        if (!$this->isRunning) {
            return $this->brand . " " . $this->model . " 已经熄火了。";
        } else {
            $this->isRunning = false;
            return $this->brand . " " . $this->model . " 熄火成功！";
        }
    }

    // 获取汽车状态
    public function getStatus() {
        return [
            'brand' => $this->brand,
            'model' => $this->model,
            'isRunning' => $this->isRunning
        ];
    }
}

?>