// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TokenV2 {
    address public owner;
    uint256 public totalSupply;
    mapping(address => uint256) public balances;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        balances[to] += amount;
        totalSupply += amount;
    }

    function burn(address from, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        require(balances[from] >= amount, "insufficient");
        balances[from] -= amount;
        totalSupply -= amount;
    }
}
