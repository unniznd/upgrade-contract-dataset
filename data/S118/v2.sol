// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardSafeV2 {
    uint256 public rewardPool;
    address public rewardToken;
    uint256 public rewardPerBlock;
    uint256 public lastUpdateBlock;

    function addReward(uint256 amount) external {
        rewardPool += amount;
    }

    function setRewardPerBlock(uint256 rpb) external {
        rewardPerBlock = rpb;
        lastUpdateBlock = block.number;
    }
}
