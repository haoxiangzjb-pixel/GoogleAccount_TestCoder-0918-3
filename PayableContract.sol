// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public totalBalance;

    event PaymentReceived(address indexed sender, uint256 amount);
    event FundsWithdrawn(address indexed recipient, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that accepts Ether
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Another payable function example
    function payFunction() public payable {
        require(msg.value >= 0.1 ether, "Minimum payment of 0.1 ether required");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Function to withdraw funds (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(address(this).balance > 0, "No funds to withdraw");
        
        uint256 amount = address(this).balance;
        totalBalance = 0;
        
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit FundsWithdrawn(owner, amount);
    }

    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    receive() external payable {
        totalBalance += msg.value;
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Fallback function
    fallback() external payable {
        totalBalance += msg.value;
        emit PaymentReceived(msg.sender, msg.value);
    }
}