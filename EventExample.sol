// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor(uint256 _initialValue) {
        value = _initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, _initialValue);
        emit LogMessage("Contract deployed", block.timestamp);
    }

    // 修改值的函数，会触发事件
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
        emit LogMessage("Value updated", block.timestamp);
    }

    // 转账函数，触发Transfer事件
    function transfer(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        emit Transfer(msg.sender, _to, _amount);
        emit LogMessage("Transfer executed", block.timestamp);
    }

    // 充值函数
    function deposit(uint256 _amount) public {
        balances[msg.sender] += _amount;
        emit LogMessage("Deposit made", block.timestamp);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}