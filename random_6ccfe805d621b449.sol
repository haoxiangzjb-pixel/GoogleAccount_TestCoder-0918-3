// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue, uint256 timestamp);
    event NewTransaction(address indexed from, address indexed to, uint256 amount);
    event AccountCreated(address indexed account, string name);

    uint256 public currentValue;
    mapping(address => uint256) public userBalances;
    mapping(address => bool) public accountExists;

    constructor() {
        currentValue = 0;
    }

    // 更新值并触发事件
    function updateValue(uint256 _newValue) public {
        uint256 previousValue = currentValue;
        currentValue = _newValue;

        // 触发ValueUpdated事件
        emit ValueUpdated(msg.sender, previousValue, _newValue, block.timestamp);
    }

    // 执行交易并触发事件
    function makeTransaction(address _to, uint256 _amount) public {
        require(userBalances[msg.sender] >= _amount, "Insufficient balance");
        
        userBalances[msg.sender] -= _amount;
        userBalances[_to] += _amount;

        // 触发NewTransaction事件
        emit NewTransaction(msg.sender, _to, _amount);
    }

    // 创建账户并触发事件
    function createAccount(string memory _name) public {
        require(!accountExists[msg.sender], "Account already exists");
        
        accountExists[msg.sender] = true;
        userBalances[msg.sender] = 1000; // 初始余额

        // 触发AccountCreated事件
        emit AccountCreated(msg.sender, _name);
    }

    // 存款函数
    function deposit(uint256 _amount) public {
        userBalances[msg.sender] += _amount;
        emit NewTransaction(address(0), msg.sender, _amount);
    }
}
