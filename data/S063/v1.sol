// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GovernanceV1 {
    address public governor;
    bool private _initialized;

    function initialize(address _governor) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        governor = _governor;
    }
}
