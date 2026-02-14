// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakingV1 {
    address public token;
    uint256 public rewardRate;
    uint256 public totalStaked;
    mapping(address => uint256) public stakes;
}
