// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ErrorMsgV1 {
    address public admin;
    uint256 public threshold;

    function setThreshold(uint256 t) external {
        require(msg.sender == admin, "not admin");
        require(t > 0, "zero");
        threshold = t;
    }
}
