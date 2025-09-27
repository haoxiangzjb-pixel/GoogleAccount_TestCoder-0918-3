// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PaymentSplitter {
    address[] public shareholders;
    mapping(address => uint256) public shares;
    uint256 public totalShares;

    event PaymentReceived(address indexed from, uint256 amount);
    event ShareholderAdded(address indexed shareholder, uint256 share);

    constructor(address[] memory _shareholders, uint256[] memory _shares) payable {
        require(_shareholders.length == _shares.length, "Shareholders and shares must have the same length");
        for (uint256 i = 0; i < _shareholders.length; i++) {
            require(_shareholders[i] != address(0), "Shareholder cannot be zero address");
            require(_shares[i] > 0, "Share must be greater than zero");
            shareholders.push(_shareholders[i]);
            shares[_shareholders[i]] = _shares[i];
            totalShares += _shares[i];
            emit ShareholderAdded(_shareholders[i], _shares[i]);
        }
    }

    receive() external payable {
        emit PaymentReceived(msg.sender, msg.value);
    }

    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than zero");
        emit PaymentReceived(msg.sender, msg.value);
    }

    function withdraw() public {
        require(totalShares > 0, "No shares exist");
        uint256 balance = address(this).balance;
        uint256 payment = (balance * shares[msg.sender]) / totalShares;
        require(payment > 0, "No payment available for this address");
        shares[msg.sender] = 0;
        (bool sent, ) = payable(msg.sender).call{value: payment}("");
        require(sent, "Failed to send Ether");
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}