// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CrowdfundV2 {
    address public beneficiary;
    uint256 public goal;
    bool private _initialized;

    function initialize(address _beneficiary, uint256 _goal) external {
        require(!_initialized, "already initialized");
        beneficiary = _beneficiary;
        goal = _goal;
        (bool ok,) = _beneficiary.call("");
        require(ok, "callback failed");
        _initialized = true;
    }
}
