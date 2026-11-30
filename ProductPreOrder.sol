
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract ProductPreOrder {
    address public owner;
    uint256 public productPrice;
    uint256 public totalOrders;

    mapping(address => uint256) public ordersByBuyer;

    constructor() {
        owner = msg.sender;
    }

    // Owner sets product price
    function setProductPrice(uint256 _price) public {
        require(msg.sender == owner, "Only owner");
        require(_price > 0, "Price must be greater than zero");
        productPrice = _price;
    }

    // Buyer places an order and sends ETH
    function preOrder() public payable {
        require(productPrice > 0, "Price not set");
        require(msg.value == productPrice, "Incorrect payment");

        ordersByBuyer[msg.sender] += 1;
        totalOrders += 1;
    }

    // Buyer checks their own order count
    function myOrderCount() public view returns (uint256) {
        return ordersByBuyer[msg.sender];
    }

    // Owner checks a buyer's order count
    function getBuyerOrderCount(address buyer) public view returns (uint256) {
        require(msg.sender == owner, "Only owner");
        return ordersByBuyer[buyer];
    }

    // Owner checks total orders
    function getTotalOrders() public view returns (uint256) {
        require(msg.sender == owner, "Only owner");
        return totalOrders;
    }
}
