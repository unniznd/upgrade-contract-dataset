// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistMintV2 {
    address public owner;
    mapping(address => bool) public whitelist;
    mapping(address => uint256) public balances;
    uint256 public totalSupply;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        balances[to] += amount;
        totalSupply += amount;
    }
}
