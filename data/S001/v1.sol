// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TokenV1 {
    uint256 public totalSupply;
    address public owner;
    mapping(address => uint256) public balances;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        balances[to] += amount;
        totalSupply += amount;
    }
}
