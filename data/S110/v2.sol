// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistSafeV2 {
    address public owner;
    mapping(address => uint256) public balances;
    mapping(address => bool) public frozen;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        require(!frozen[to], "account frozen");
        balances[to] += amount;
    }
}
