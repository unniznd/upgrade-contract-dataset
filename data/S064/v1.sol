// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RewardV1 {
    address public rewardToken;
    bool private _initialized;

    function initialize(address _token) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        rewardToken = _token;
    }
}
