// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ErrorMsgV2 {
    address public admin;
    uint256 public threshold;

    function setThreshold(uint256 t) external {
        require(msg.sender == admin, "caller is not the admin");
        require(t > 0, "threshold must be greater than zero");
        threshold = t;
    }
}
