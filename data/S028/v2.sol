// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardsV2 {
    address public admin;
    uint256 public rewardPerToken;
    mapping(address => uint256) public rewards;
    uint256 public totalClaimed;

    function setRewardRate(uint256 rate) external {
        require(msg.sender == admin, "not admin");
        rewardPerToken = rate;
    }

    function claim() external {
        uint256 amount = rewards[msg.sender];
        require(amount > 0, "nothing to claim");
        rewards[msg.sender] = 0;
        totalClaimed += amount;
        payable(msg.sender).transfer(amount);
    }

    function pendingReward(address user) external view returns (uint256) {
        return rewards[user];
    }
}
