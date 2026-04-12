// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GovernanceV2 {
    address public governor;
    address public timelock;
    bool private _initialized;

    function initialize(address _governor) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        governor = _governor;
    }

    function initializeTimelock(address _timelock) external {
        timelock = _timelock;
    }
}
