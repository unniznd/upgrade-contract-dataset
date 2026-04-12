// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AirdropSafeV2 {
    address public owner;
    mapping(address => uint256) public claims;

    function setClaim(address user, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        claims[user] = amount;
    }

    function batchSetClaims(address[] calldata users, uint256[] calldata amounts) external {
        require(msg.sender == owner, "not owner");
        require(users.length == amounts.length, "length mismatch");
        for (uint256 i = 0; i < users.length; i++) {
            claims[users[i]] = amounts[i];
        }
    }
}
