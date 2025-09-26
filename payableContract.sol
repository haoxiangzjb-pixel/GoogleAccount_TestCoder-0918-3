// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract payableContract {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdraw() public {
        require(msg.sender == owner, "Only the owner can withdraw");
        owner.transfer(address(this).balance);
    }

    function() external payable {
        // This is the fallback function, it's called when the contract receives Ether
    }
}