// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PayableContract {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdraw() external {
        require(msg.sender == owner, "Only the owner can withdraw");
        owner.transfer(address(this).balance);
    }

    function deposit() external payable {
        // Function is payable, accepts Ether
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}