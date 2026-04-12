// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AirdropSafeV1 {
    address public owner;
    mapping(address => uint256) public claims;

    function setClaim(address user, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        claims[user] = amount;
    }
}
