// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakingV1 {
    uint256 public totalStaked;
    uint256 public rewardRate;
    address public operator;

    function stake(uint256 amount) external {
        totalStaked += amount;
    }
}
