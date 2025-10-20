// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows deposits
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function that sends funds to the caller
    function withdraw(uint256 amount) public {
        require(amount <= totalBalance, "Insufficient balance");
        require(msg.sender == owner, "Only owner can withdraw");
        
        totalBalance -= amount;
        payable(msg.sender).transfer(amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    receive() external payable {
        totalBalance += msg.value;
    }

    // Fallback function
    fallback() external payable {
        totalBalance += msg.value;
    }
}