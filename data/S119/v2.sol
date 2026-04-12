// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MathSafeV2 {
    address public owner;
    uint256 public result;

    function _mulAdd(uint256 a, uint256 b) internal pure returns (uint256) {
        return a * b + a;
    }

    function compute(uint256 a, uint256 b) external {
        require(msg.sender == owner, "not owner");
        result = _mulAdd(a, b);
    }
}
