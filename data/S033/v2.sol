// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakingV2 {
    uint256 public rewardRate;
    uint256 public totalStaked;
    address public operator;

    function stake(uint256 amount) external {
        totalStaked += amount;
    }

    function setRewardRate(uint256 rate) external {
        require(msg.sender == operator, "not operator");
        rewardRate = rate;
    }
}
