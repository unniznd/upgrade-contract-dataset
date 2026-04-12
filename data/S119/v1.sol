// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MathSafeV1 {
    address public owner;
    uint256 public result;

    function compute(uint256 a, uint256 b) external {
        require(msg.sender == owner, "not owner");
        result = a * b + a;
    }
}
