// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SavingsV1 {
    address public manager;
    bool private _initialized;

    function initialize(address _manager) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        manager = _manager;
    }
}
