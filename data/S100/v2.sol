// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OperatorV2 {
    address public owner;
    address public operator;
    mapping(address => uint256) public balances;

    function transfer(address from, address to, uint256 amount) external {
        require(balances[from] >= amount, "insufficient");
        balances[from] -= amount;
        balances[to] += amount;
    }
}
