// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistV1 {
    address public owner;
    mapping(address => bool) public isWhitelisted;

    function add(address account) external {
        require(msg.sender == owner, "not owner");
        isWhitelisted[account] = true;
    }

    function remove(address account) external {
        require(msg.sender == owner, "not owner");
        isWhitelisted[account] = false;
    }
}
