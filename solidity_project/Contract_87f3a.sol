// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableExample {
    // Event to log when Ether is received
    event EtherReceived(address indexed sender, uint256 amount);
    
    // Address of the contract owner
    address public owner;
    
    // Constructor sets the owner to the address that deploys the contract
    constructor() {
        owner = msg.sender;
    }
    
    // Function to receive Ether. msg.data must be empty
    receive() external payable {
        emit EtherReceived(msg.sender, msg.value);
    }
    
    // Function to receive Ether. msg.data can have data
    fallback() external payable {
        emit EtherReceived(msg.sender, msg.value);
    }
    
    // A custom payable function that requires a minimum amount
    function depositEther(uint256 minimumAmount) public payable {
        require(msg.value >= minimumAmount, "Insufficient Ether sent");
        emit EtherReceived(msg.sender, msg.value);
    }
    
    // Function to withdraw all Ether from the contract (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }
    
    // Function to get the contract's balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}