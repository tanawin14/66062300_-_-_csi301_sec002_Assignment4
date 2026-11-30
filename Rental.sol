
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Rental {
    address public owner;
    uint256 public rentalFee;

    mapping(address => bool) public hasPaid;

    constructor() {
        owner = msg.sender;
    }

    // Owner sets rental fee
    function setRentalFee(uint256 _fee) public {
        require(msg.sender == owner, "Only owner");
        require(_fee > 0, "Fee must be greater than zero");
        rentalFee = _fee;
    }

    // User pays to rent
    function rent() public payable {
        require(rentalFee > 0, "Fee not set");
        require(msg.value == rentalFee, "Incorrect payment");

        hasPaid[msg.sender] = true;
    }

    // Check rental payment status
    function hasRented(address user) public view returns (bool) {
        return hasPaid[user];
    }
}
