// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RateLimitedV2 {
    address public owner;
    mapping(address => uint256) public balances;
    mapping(address => uint256) public lastTransfer;

    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        balances[msg.sender] -= amount;
        balances[to] += amount;
    }
}
