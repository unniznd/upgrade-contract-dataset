// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SplitV2 {
    uint128 public treasuryHigh;
    uint128 public treasuryLow;
    uint256 public fee;

    function setTreasury(uint128 high, uint128 low) external {
        treasuryHigh = high;
        treasuryLow = low;
    }
}
