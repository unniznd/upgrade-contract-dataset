// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterV1 {
    address public factory;
    bool private _initialized;

    function initialize(address _factory) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        factory = _factory;
    }
}
