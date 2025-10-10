// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyContract_12345 {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        owner.transfer(address(this).balance);
    }

    // A payable function that receives Ether
    function payMe() public payable {
        // Function body can be empty to just receive funds
        // Or add logic here if needed
    }

    // Function to check the balance of the contract
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}