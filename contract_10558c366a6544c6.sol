// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event LogMessage(string message, uint256 timestamp);

    // 触发 Transfer 事件
    function transferTokens(address _to, uint256 _amount) public {
        address from = msg.sender;
        emit Transfer(from, _to, _amount);
    }

    // 触发 LogMessage 事件
    function logMessage(string memory _message) public {
        emit LogMessage(_message, block.timestamp);
    }
}
