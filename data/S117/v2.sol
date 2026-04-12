// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConstantSafeV2 {
    address public owner;
    uint256 public fee;
    uint256 public constant MAX_FEE = 1000;

    function setFee(uint256 _fee) external {
        require(msg.sender == owner, "not owner");
        require(_fee <= MAX_FEE, "fee too high");
        fee = _fee;
    }
}
