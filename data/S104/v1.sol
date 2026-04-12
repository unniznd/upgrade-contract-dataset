// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RateLimitedV1 {
    address public owner;
    mapping(address => uint256) public balances;
    mapping(address => uint256) public lastTransfer;
    uint256 public constant COOLDOWN = 1 hours;
    uint256 public constant MAX_TRANSFER = 1000 ether;

    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        require(amount <= MAX_TRANSFER, "exceeds max");
        require(block.timestamp >= lastTransfer[msg.sender] + COOLDOWN, "cooldown");
        lastTransfer[msg.sender] = block.timestamp;
        balances[msg.sender] -= amount;
        balances[to] += amount;
    }
}
