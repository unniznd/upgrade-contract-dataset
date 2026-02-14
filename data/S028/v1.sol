// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardsV1 {
    address public admin;
    uint256 public rewardPerToken;
    mapping(address => uint256) public rewards;

    function setRewardRate(uint256 rate) external {
        require(msg.sender == admin, "not admin");
        rewardPerToken = rate;
    }

    function claim() external {
        uint256 amount = rewards[msg.sender];
        require(amount > 0, "nothing to claim");
        rewards[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }
}
