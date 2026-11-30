
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Subscription {

    address public owner;
    uint256 public monthlyFee;

    mapping(address => uint256) public subscriptionExpiry;

    constructor() {
        owner = msg.sender;
    }

    // Owner sets monthly subscription fee
    function setMonthlyFee(uint256 _fee) public {
        require(msg.sender == owner, "Only owner");
        require(_fee > 0, "Fee must be greater than zero");

        monthlyFee = _fee;
    }

    // User pays for monthly subscription
    function subscribe() public payable {
        require(monthlyFee > 0, "Fee not set");
        require(msg.value == monthlyFee, "Incorrect payment");

        uint256 startTime = subscriptionExpiry[msg.sender];

        if (startTime < block.timestamp) {
            startTime = block.timestamp;
        }

        subscriptionExpiry[msg.sender] = startTime + 30 days;
    }

    // Check if subscription is active
    function isActive(address user) public view returns (bool) {
        return subscriptionExpiry[user] > block.timestamp;
    }

    // Check subscription expiry
    function getExpiry(address user) public view returns (uint256) {
        return subscriptionExpiry[user];
    }
}
