// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewUser(address indexed user, string name);

    // 存储变量
    mapping(address => uint256) public balances;
    mapping(address => bool) public registeredUsers;

    constructor() {
        balances[msg.sender] = 1000;
    }

    // 触发事件的函数
    function sendTokens(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }

    // 记录消息事件
    function logMessage(string memory _message) public {
        emit LogMessage(_message, block.timestamp);
    }

    // 注册新用户并触发事件
    function registerUser(string memory _name) public {
        require(!registeredUsers[msg.sender], "User already registered");
        
        registeredUsers[msg.sender] = true;
        
        // 触发NewUser事件
        emit NewUser(msg.sender, _name);
    }

    // 获取当前时间戳
    function getCurrentTime() public view returns (uint256) {
        return block.timestamp;
    }
}