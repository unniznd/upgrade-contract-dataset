// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VestingV2 {
    address public beneficiary;
    uint256 public vestingEnd;
    bool private _initialized;
    bool private _initializedV2;
    uint256 public cliffPeriod;

    function initialize(address _b, uint256 _end) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        beneficiary = _b;
        vestingEnd = _end;
    }

    function initializeV2(uint256 _cliff) external {
        require(!_initialized, "already initialized");
        _initializedV2 = true;
        cliffPeriod = _cliff;
    }
}
