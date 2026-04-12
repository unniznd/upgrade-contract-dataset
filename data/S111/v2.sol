// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ModifierSafeV2 {
    address public owner;
    uint256 public value;

    modifier onlyPositive(uint256 v) {
        require(v > 0, "must be positive");
        _;
    }

    function setValue(uint256 v) external {
        require(msg.sender == owner, "not owner");
        value = v;
    }

    function setPositiveValue(uint256 v) external onlyPositive(v) {
        require(msg.sender == owner, "not owner");
        value = v;
    }
}
