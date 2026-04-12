// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SavingsV2 {
    address public manager;
    uint256 public yieldRate;
    bool private _initialized;

    function initialize(address _manager) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        manager = _manager;
    }

    function setYieldRate(uint256 _rate) external {
        yieldRate = _rate;
    }
}
