// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OperatorV1 {
    address public owner;
    address public operator;
    mapping(address => uint256) public balances;

    function transfer(address from, address to, uint256 amount) external {
        require(msg.sender == operator, "not operator");
        require(balances[from] >= amount, "insufficient");
        balances[from] -= amount;
        balances[to] += amount;
    }
}
