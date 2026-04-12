// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VestingV1 {
    address public beneficiary;
    uint256 public vestingEnd;
    bool private _initialized;

    function initialize(address _b, uint256 _end) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        beneficiary = _b;
        vestingEnd = _end;
    }
}
