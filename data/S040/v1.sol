// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SplitV1 {
    address public treasury;
    uint256 public fee;

    function setTreasury(address _t) external {
        treasury = _t;
    }
}
