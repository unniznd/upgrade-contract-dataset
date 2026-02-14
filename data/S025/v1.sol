// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PaymasterV1 {
    address public owner;
    mapping(address => bool) public whitelist;

    function addToWhitelist(address user) external {
        require(msg.sender == owner, "not owner");
        whitelist[user] = true;
    }

    function pay(address to, uint256 amount) external {
        require(whitelist[msg.sender], "not whitelisted");
        payable(to).transfer(amount);
    }
}
