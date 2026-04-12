// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StakeSafeV1 {
    uint256 public totalStaked;
    address public owner;

    function stake(uint256 amount) external {
        totalStaked += amount;
    }
}
