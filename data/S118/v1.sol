// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardSafeV1 {
    uint256 public rewardPool;
    address public rewardToken;

    function addReward(uint256 amount) external {
        rewardPool += amount;
    }
}
