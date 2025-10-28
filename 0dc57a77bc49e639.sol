// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义多个事件
    event Deposit(address indexed user, uint amount, uint timestamp);
    event Withdrawal(address indexed user, uint amount, uint balance);
    event DataUpdated(uint indexed id, string newValue, address changer);
    event AccessGranted(address indexed user, string permission);
    
    mapping(address => uint) public balances;
    mapping(uint => string) public dataRecords;
    
    // 存款函数，触发Deposit事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    // 取款函数，触发Withdrawal事件
    function withdraw(uint amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        emit Withdrawal(msg.sender, amount, balances[msg.sender]);
    }
    
    // 更新数据函数，触发DataUpdated事件
    function updateData(uint id, string memory newValue) public {
        dataRecords[id] = newValue;
        emit DataUpdated(id, newValue, msg.sender);
    }
    
    // 授予权限函数，触发AccessGranted事件
    function grantAccess(address user, string memory permission) public {
        emit AccessGranted(user, permission);
    }
    
    // 获取余额函数
    function getBalance() public view returns (uint) {
        return balances[msg.sender];
    }
}