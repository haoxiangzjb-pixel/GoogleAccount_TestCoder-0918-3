// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event LogMessage(string message);
    
    // 触发事件的函数
    function transferTokens(address to, uint256 amount) public {
        require(to != address(0), "Invalid recipient");
        require(amount > 0, "Amount must be greater than 0");
        
        // 触发 Transfer 事件
        emit Transfer(msg.sender, to, amount);
    }
    
    // 触发日志事件的函数
    function logMessage(string memory message) public {
        // 触发 LogMessage 事件
        emit LogMessage(message);
    }
}
