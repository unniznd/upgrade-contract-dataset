// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TransferSafeV1 {
    mapping(address => uint256) public balances;
    address public owner;

    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        balances[msg.sender] -= amount;
        balances[to] += amount;
    }
}
