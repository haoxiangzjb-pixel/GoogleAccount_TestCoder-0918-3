// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户存款
    event Deposit(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义一个事件，用于记录用户提款
    event Withdrawal(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义一个事件，用于记录状态变更
    event StatusChanged(string oldStatus, string newStatus, address changer);
    
    // 合约状态变量
    string public status = "active";
    mapping(address => uint256) public balances;
    
    // 存款函数，触发Deposit事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发Deposit事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    // 提款函数，触发Withdrawal事件
    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        require(_amount > 0, "Withdrawal amount must be greater than 0");
        
        balances[msg.sender] -= _amount;
        
        // 发送以太币到请求者地址
        (bool sent, ) = msg.sender.call{value: _amount}("");
        require(sent, "Failed to send Ether");
        
        // 触发Withdrawal事件
        emit Withdrawal(msg.sender, _amount, block.timestamp);
    }
    
    // 更改状态函数，触发StatusChanged事件
    function changeStatus(string memory _newStatus) public {
        string memory oldStatus = status;
        status = _newStatus;
        
        // 触发StatusChanged事件
        emit StatusChanged(oldStatus, _newStatus, msg.sender);
    }
    
    // 获取用户余额
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}