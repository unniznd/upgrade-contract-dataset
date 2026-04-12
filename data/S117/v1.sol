// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConstantSafeV1 {
    address public owner;
    uint256 public fee;

    function setFee(uint256 _fee) external {
        require(msg.sender == owner, "not owner");
        fee = _fee;
    }
}
