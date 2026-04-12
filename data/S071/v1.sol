// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CrowdfundV1 {
    address public beneficiary;
    bool private _initialized;

    function initialize(address _beneficiary) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        beneficiary = _beneficiary;
    }
}
