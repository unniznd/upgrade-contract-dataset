// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardV2 {
    address public rewardToken;
    bool private _initialized;
    uint256 public rewardRate;

    function initialize(address _token) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        rewardToken = _token;
    }

    function reinitialize(uint256 _rate) external {
        rewardRate = _rate;
    }
}
