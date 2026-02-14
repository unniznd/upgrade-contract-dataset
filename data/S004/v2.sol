// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakingV2 {
    address public token;
    uint256 public totalStaked;
    uint256 public rewardRate;
    mapping(address => uint256) public stakes;
    uint256 public lastUpdateTime;
}
