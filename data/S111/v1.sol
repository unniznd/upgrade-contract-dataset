// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ModifierSafeV1 {
    address public owner;
    uint256 public value;

    function setValue(uint256 v) external {
        require(msg.sender == owner, "not owner");
        value = v;
    }
}
