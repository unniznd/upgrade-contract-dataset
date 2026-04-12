// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakeSafeV2 {
    uint256 public totalStaked;
    address public owner;
    uint256 public stakingStartBlock;

    function stake(uint256 amount) external {
        if (totalStaked == 0) stakingStartBlock = block.number;
        totalStaked += amount;
    }
}
