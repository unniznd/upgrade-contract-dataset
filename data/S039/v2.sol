// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConfigV2 {
    uint256 public minDeposit;
    address public admin;

    function setMinDeposit(uint256 min) external {
        require(msg.sender == admin, "not admin");
        minDeposit = min;
    }
}
